.class public Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;
.super Landroid/widget/FrameLayout;
.source "H32PhonePanel.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel$Entry;
  }
.end annotation

.field final static ANIM_FRAME_DURATION:I = 16

.field final static EXPANDED_FULL_OPEN:I = -10001

.field final static EXPANDED_LEAVE_ALONE:I = -10000

.field animAccel:F

.field animLastTime:J

.field animVel:F

.field animY:F

.field final animateRunnable:Ljava/lang/Runnable;

.field animating:Z

.field animatingReveal:Z

.field attached:Z

.field final carrier:Landroid/widget/TextView;

.field final clearButton:Landroid/widget/TextView;

.field closeH:I

.field final closeView:Landroid/widget/ImageView;

.field curAnimationTime:J

.field final density:F

.field displayH:I

.field displayHeight:F

.field edgeBorder:I

.field expanded:Z

.field final expandedView:Landroid/widget/LinearLayout;

.field expandedVisible:Z

.field final handler:Landroid/os/Handler;

.field final latest:Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/ArrayList",
      "<",
      "Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel$Entry;",
      ">;"
    }
  .end annotation
.end field

.field final latestItems:Landroid/widget/LinearLayout;

.field final latestTitle:Landroid/widget/TextView;

.field final noNotificationsTitle:Landroid/widget/TextView;

.field final ongoing:Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/ArrayList",
      "<",
      "Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel$Entry;",
      ">;"
    }
  .end annotation
.end field

.field final ongoingItems:Landroid/widget/LinearLayout;

.field final ongoingTitle:Landroid/widget/TextView;

.field panelH:I

.field panelW:I

.field params:Landroid/view/WindowManager$LayoutParams;

.field final physScale:F

.field final revealRunnable:Ljava/lang/Runnable;

.field final scroll:Landroid/widget/ScrollView;

.field final slider:Landroid/widget/FrameLayout;

.field final spnReceiver:Landroid/content/BroadcastReceiver;

.field statusBarH:I

.field final svc:Landroid/accessibilityservice/AccessibilityService;

.field tracking:Z

.field trackingPosition:I

.field velocityTracker:Landroid/view/VelocityTracker;

.field viewDelta:I

.field final wm:Landroid/view/WindowManager;

.method public constructor <init>(Landroid/accessibilityservice/AccessibilityService;)V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L6
  .registers 14
  .prologue
    const/high16 v11, 0x3f800000
    const/4 v10, 1
    const/4 v9, -2
    const/4 v8, 0
    const/4 v7, -1
  .line 128
    invoke-direct { p0, p1 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
  .line 56
    new-instance v0, Landroid/os/Handler;
    invoke-direct { v0 }, Landroid/os/Handler;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->handler:Landroid/os/Handler;
  .line 78
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->ongoing:Ljava/util/ArrayList;
  .line 79
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->latest:Ljava/util/ArrayList;
  .line 87
    new-instance v0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel$1;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel$1;-><init>(Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->animateRunnable:Ljava/lang/Runnable;
  .line 93
    new-instance v0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel$2;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel$2;-><init>(Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->revealRunnable:Ljava/lang/Runnable;
  .line 295
    new-instance v0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel$5;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel$5;-><init>(Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->spnReceiver:Landroid/content/BroadcastReceiver;
  .line 129
    iput-object p1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->svc:Landroid/accessibilityservice/AccessibilityService;
  .line 130
    const-string v0, "window"
    invoke-virtual { p1, v0 }, Landroid/accessibilityservice/AccessibilityService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/view/WindowManager;
    iput-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->wm:Landroid/view/WindowManager;
  .line 131
    invoke-virtual { p1 }, Landroid/accessibilityservice/AccessibilityService;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v0
    iget v0, v0, Landroid/util/DisplayMetrics;->density:F
    iput v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->density:F
  .line 132
    iget v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->density:F
    const/high16 v1, 0x3fc00000
    div-float/2addr v0, v1
    iput v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->physScale:F
  .line 133
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->computeGeometry()V
  .line 134
    const/16 v0, 8
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->setVisibility(I)V
  .line 136
    new-instance v0, Landroid/widget/FrameLayout;
    invoke-direct { v0, p1 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->slider:Landroid/widget/FrameLayout;
  .line 137
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->slider:Landroid/widget/FrameLayout;
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;
    invoke-direct { v1, v7, v7 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-virtual { p0, v0, v1 }, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 140
    new-instance v1, Landroid/widget/LinearLayout;
    invoke-direct { v1, p1 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
  .line 141
    invoke-virtual { v1, v10 }, Landroid/widget/LinearLayout;->setOrientation(I)V
  .line 143
    new-instance v2, Landroid/view/View;
    invoke-direct { v2, p1 }, Landroid/view/View;-><init>(Landroid/content/Context;)V
  .line 144
    const-string v0, "status_bar_background"
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->res(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    move-result-object v0
  .line 145
    instance-of v3, v0, Landroid/graphics/drawable/NinePatchDrawable;
    if-eqz v3, :L1
  :L0
  .line 147
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-virtual { v0 }, Landroid/accessibilityservice/AccessibilityService;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    iget-object v3, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->svc:Landroid/accessibilityservice/AccessibilityService;
  .line 148
    invoke-virtual { v3 }, Landroid/accessibilityservice/AccessibilityService;->getResources()Landroid/content/res/Resources;
    move-result-object v3
    const-string v4, "h32p_status_bar_background"
    const-string v5, "drawable"
    iget-object v6, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-virtual { v6 }, Landroid/accessibilityservice/AccessibilityService;->getPackageName()Ljava/lang/String;
    move-result-object v6
    invoke-virtual { v3, v4, v5, v6 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v3
  .line 147
    invoke-static { v0, v3 }, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;
    move-result-object v3
  .line 149
    new-instance v0, Landroid/graphics/drawable/BitmapDrawable;
    iget-object v4, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-virtual { v4 }, Landroid/accessibilityservice/AccessibilityService;->getResources()Landroid/content/res/Resources;
    move-result-object v4
    invoke-direct { v0, v4, v3 }, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V
  .line 150
    sget-object v3, Landroid/graphics/Shader$TileMode;->REPEAT:Landroid/graphics/Shader$TileMode;
    sget-object v4, Landroid/graphics/Shader$TileMode;->REPEAT:Landroid/graphics/Shader$TileMode;
    invoke-virtual { v0, v3, v4 }, Landroid/graphics/drawable/BitmapDrawable;->setTileModeXY(Landroid/graphics/Shader$TileMode;Landroid/graphics/Shader$TileMode;)V
  .line 151
    const/4 v3, 0
    invoke-virtual { v0, v3 }, Landroid/graphics/drawable/BitmapDrawable;->setDither(Z)V
  :L1
  .line 157
    if-eqz v0, :L7
  .line 158
    invoke-virtual { v2, v0 }, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V
  :L2
  .line 162
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v0, v7, v8, v11 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
    invoke-virtual { v1, v2, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 163
    new-instance v0, Landroid/widget/ImageView;
    invoke-direct { v0, p1 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->closeView:Landroid/widget/ImageView;
  .line 164
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->closeView:Landroid/widget/ImageView;
    sget-object v2, Landroid/widget/ImageView$ScaleType;->FIT_XY:Landroid/widget/ImageView$ScaleType;
    invoke-virtual { v0, v2 }, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V
  .line 165
    const-string v0, "shade_handlebar"
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->res(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    move-result-object v0
  .line 166
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->closeView:Landroid/widget/ImageView;
    invoke-virtual { v2, v0 }, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
  .line 167
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->closeView:Landroid/widget/ImageView;
    new-instance v3, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel$3;
    invoke-direct { v3, p0 }, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel$3;-><init>(Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;)V
    invoke-virtual { v2, v3 }, Landroid/widget/ImageView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V
  .line 175
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->closeView:Landroid/widget/ImageView;
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v3, v7, v9 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v1, v2, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 176
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->slider:Landroid/widget/FrameLayout;
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;
    invoke-direct { v3, v7, v7 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v2, v1, v3 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 177
    if-eqz v0, :L8
    invoke-virtual { v0 }, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I
    move-result v0
  :L3
    iput v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->closeH:I
  .line 180
    new-instance v0, Landroid/widget/LinearLayout;
    invoke-direct { v0, p1 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->expandedView:Landroid/widget/LinearLayout;
  .line 181
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->expandedView:Landroid/widget/LinearLayout;
    invoke-virtual { v0, v10 }, Landroid/widget/LinearLayout;->setOrientation(I)V
  .line 182
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;
    invoke-direct { v0, v7, v7 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
  .line 183
    iget v1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->closeH:I
    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I
  .line 184
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->slider:Landroid/widget/FrameLayout;
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->expandedView:Landroid/widget/LinearLayout;
    invoke-virtual { v1, v2, v0 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 187
    new-instance v0, Landroid/widget/LinearLayout;
    invoke-direct { v0, p1 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
  .line 188
    invoke-virtual { v0, v8 }, Landroid/widget/LinearLayout;->setOrientation(I)V
  .line 189
    const-string v1, "shade_header_background"
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->res(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V
  .line 190
    new-instance v1, Landroid/graphics/Rect;
    invoke-direct { v1 }, Landroid/graphics/Rect;-><init>()V
  .line 191
    invoke-virtual { v0 }, Landroid/widget/LinearLayout;->getBackground()Landroid/graphics/drawable/Drawable;
    move-result-object v2
    if-eqz v2, :L4
  .line 192
    invoke-virtual { v0 }, Landroid/widget/LinearLayout;->getBackground()Landroid/graphics/drawable/Drawable;
    move-result-object v2
    invoke-virtual { v2, v1 }, Landroid/graphics/drawable/Drawable;->getPadding(Landroid/graphics/Rect;)Z
  :L4
  .line 194
    iget v2, v1, Landroid/graphics/Rect;->left:I
    iget v3, v1, Landroid/graphics/Rect;->top:I
    const/high16 v4, 0x40400000
    invoke-virtual { p0, v4 }, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->dp(F)I
    move-result v4
    add-int/2addr v3, v4
    iget v4, v1, Landroid/graphics/Rect;->right:I
    const/high16 v5, 0x40400000
    invoke-virtual { p0, v5 }, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->dp(F)I
    move-result v5
    add-int/2addr v4, v5
    iget v1, v1, Landroid/graphics/Rect;->bottom:I
    const/high16 v5, 0x40a00000
    invoke-virtual { p0, v5 }, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->dp(F)I
    move-result v5
    add-int/2addr v1, v5
    invoke-virtual { v0, v2, v3, v4, v1 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 195
    const/high16 v1, 0x41b00000
    const v2, -4276546
    invoke-virtual { p0, v1, v2, v8 }, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->text(FIZ)Landroid/widget/TextView;
    move-result-object v1
    iput-object v1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->carrier:Landroid/widget/TextView;
  .line 196
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->carrier:Landroid/widget/TextView;
    const/high16 v2, 0x40800000
    invoke-virtual { p0, v2 }, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->dp(F)I
    move-result v2
    invoke-virtual { p0, v11 }, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->dp(F)I
    move-result v3
    invoke-virtual { v1, v2, v8, v8, v3 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 197
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v1, v8, v9, v11 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
  .line 198
    invoke-virtual { p0, v11 }, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->dp(F)I
    move-result v2
    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I
  .line 199
    const/high16 v2, 0x40a00000
    invoke-virtual { p0, v2 }, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->dp(F)I
    move-result v2
    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I
  .line 200
    const/16 v2, 16
    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->gravity:I
  .line 201
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->carrier:Landroid/widget/TextView;
    invoke-virtual { v0, v2, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 202
    const/high16 v1, 0x41600000
    const/high16 v2, 0xff000000
    invoke-virtual { p0, v1, v2, v8 }, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->text(FIZ)Landroid/widget/TextView;
    move-result-object v1
    iput-object v1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->clearButton:Landroid/widget/TextView;
  .line 203
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->clearButton:Landroid/widget/TextView;
    const-string v2, "Clear"
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 204
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->clearButton:Landroid/widget/TextView;
    const/16 v2, 17
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setGravity(I)V
  .line 205
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->clearButton:Landroid/widget/TextView;
    const-string v2, "btn_default_small"
    invoke-virtual { p0, v2 }, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->res(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    move-result-object v2
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V
  .line 206
    new-instance v1, Landroid/graphics/Rect;
    invoke-direct { v1 }, Landroid/graphics/Rect;-><init>()V
  .line 207
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->clearButton:Landroid/widget/TextView;
    invoke-virtual { v2 }, Landroid/widget/TextView;->getBackground()Landroid/graphics/drawable/Drawable;
    move-result-object v2
    if-eqz v2, :L5
  .line 208
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->clearButton:Landroid/widget/TextView;
    invoke-virtual { v2 }, Landroid/widget/TextView;->getBackground()Landroid/graphics/drawable/Drawable;
    move-result-object v2
    invoke-virtual { v2, v1 }, Landroid/graphics/drawable/Drawable;->getPadding(Landroid/graphics/Rect;)Z
  :L5
  .line 210
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->clearButton:Landroid/widget/TextView;
    const/high16 v3, 0x41700000
    invoke-virtual { p0, v3 }, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->dp(F)I
    move-result v3
    iget v4, v1, Landroid/graphics/Rect;->top:I
    const/high16 v5, 0x41700000
    invoke-virtual { p0, v5 }, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->dp(F)I
    move-result v5
    iget v1, v1, Landroid/graphics/Rect;->bottom:I
    invoke-virtual { v2, v3, v4, v5, v1 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 211
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->clearButton:Landroid/widget/TextView;
    invoke-virtual { v1, v10 }, Landroid/widget/TextView;->setClickable(Z)V
  .line 212
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->clearButton:Landroid/widget/TextView;
    new-instance v2, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel$4;
    invoke-direct { v2, p0 }, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel$4;-><init>(Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;)V
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 223
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v1, v9, v9 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
  .line 224
    const/16 v2, 16
    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->gravity:I
  .line 225
    const/high16 v2, 0x40800000
    invoke-virtual { p0, v2 }, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->dp(F)I
    move-result v2
    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I
  .line 226
    invoke-virtual { p0, v11 }, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->dp(F)I
    move-result v2
    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I
  .line 227
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->clearButton:Landroid/widget/TextView;
    invoke-virtual { v0, v2, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 228
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->expandedView:Landroid/widget/LinearLayout;
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v2, v7, v9 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v1, v0, v2 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 231
    new-instance v0, Landroid/widget/FrameLayout;
    invoke-direct { v0, p1 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
  .line 232
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->expandedView:Landroid/widget/LinearLayout;
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v2, v7, v8, v11 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
    invoke-virtual { v1, v0, v2 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 233
    new-instance v1, Landroid/widget/ScrollView;
    invoke-direct { v1, p1 }, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V
    iput-object v1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->scroll:Landroid/widget/ScrollView;
  .line 234
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->scroll:Landroid/widget/ScrollView;
    invoke-virtual { v1, v8 }, Landroid/widget/ScrollView;->setVerticalFadingEdgeEnabled(Z)V
  .line 235
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->scroll:Landroid/widget/ScrollView;
    invoke-virtual { v1, v10 }, Landroid/widget/ScrollView;->setOverScrollMode(I)V
  .line 236
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->scroll:Landroid/widget/ScrollView;
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;
    invoke-direct { v2, v7, v7 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v0, v1, v2 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 237
    new-instance v1, Landroid/widget/LinearLayout;
    invoke-direct { v1, p1 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
  .line 238
    invoke-virtual { v1, v10 }, Landroid/widget/LinearLayout;->setOrientation(I)V
  .line 239
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->scroll:Landroid/widget/ScrollView;
    new-instance v3, Landroid/view/ViewGroup$LayoutParams;
    invoke-direct { v3, v7, v9 }, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V
    invoke-virtual { v2, v1, v3 }, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 240
    const-string v2, "No notifications"
    invoke-virtual { p0, v2 }, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->title(Ljava/lang/String;)Landroid/widget/TextView;
    move-result-object v2
    iput-object v2, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->noNotificationsTitle:Landroid/widget/TextView;
  .line 241
    const-string v2, "Ongoing"
    invoke-virtual { p0, v2 }, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->title(Ljava/lang/String;)Landroid/widget/TextView;
    move-result-object v2
    iput-object v2, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->ongoingTitle:Landroid/widget/TextView;
  .line 242
    const-string v2, "Notifications"
    invoke-virtual { p0, v2 }, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->title(Ljava/lang/String;)Landroid/widget/TextView;
    move-result-object v2
    iput-object v2, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->latestTitle:Landroid/widget/TextView;
  .line 243
    new-instance v2, Landroid/widget/LinearLayout;
    invoke-direct { v2, p1 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    iput-object v2, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->ongoingItems:Landroid/widget/LinearLayout;
  .line 244
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->ongoingItems:Landroid/widget/LinearLayout;
    invoke-virtual { v2, v10 }, Landroid/widget/LinearLayout;->setOrientation(I)V
  .line 245
    new-instance v2, Landroid/widget/LinearLayout;
    invoke-direct { v2, p1 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    iput-object v2, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->latestItems:Landroid/widget/LinearLayout;
  .line 246
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->latestItems:Landroid/widget/LinearLayout;
    invoke-virtual { v2, v10 }, Landroid/widget/LinearLayout;->setOrientation(I)V
  .line 247
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->noNotificationsTitle:Landroid/widget/TextView;
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v3, v7, v9 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v1, v2, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 248
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->ongoingTitle:Landroid/widget/TextView;
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v3, v7, v9 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v1, v2, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 249
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->ongoingItems:Landroid/widget/LinearLayout;
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v3, v7, v9 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v1, v2, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 250
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->latestTitle:Landroid/widget/TextView;
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v3, v7, v9 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v1, v2, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 251
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->latestItems:Landroid/widget/LinearLayout;
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v3, v7, v9 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v1, v2, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 252
    new-instance v1, Landroid/widget/ImageView;
    invoke-direct { v1, p1 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
  .line 253
    const-string v2, "title_bar_shadow"
    invoke-virtual { p0, v2 }, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->res(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    move-result-object v2
    invoke-virtual { v1, v2 }, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
  .line 254
    sget-object v2, Landroid/widget/ImageView$ScaleType;->FIT_XY:Landroid/widget/ImageView$ScaleType;
    invoke-virtual { v1, v2 }, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V
  .line 255
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;
    invoke-direct { v2, v7, v7 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v0, v1, v2 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 257
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->setAreThereNotifications()V
  .line 258
    const/4 v0, 0
    const/4 v1, 0
    invoke-virtual { p0, v8, v0, v8, v1 }, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->updateNetworkName(ZLjava/lang/String;ZLjava/lang/String;)V
  .line 259
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->slider:Landroid/widget/FrameLayout;
    iget v1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->panelH:I
    neg-int v1, v1
    int-to-float v1, v1
    invoke-virtual { v0, v1 }, Landroid/widget/FrameLayout;->setTranslationY(F)V
  .line 260
    iget v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->displayH:I
    neg-int v0, v0
    iput v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->trackingPosition:I
  .line 261
    invoke-static { p0 }, Lcom/techno/technoui/settings/customfont/Fonts;->apply(Landroid/view/View;)V
  .line 262
    return-void
  :L6
  .line 153
    move-exception v0
  .line 154
    const/4 v0, 0
    goto/16 :L1
  :L7
  .line 160
    const v0, -14606047
    invoke-virtual { v2, v0 }, Landroid/view/View;->setBackgroundColor(I)V
    goto/16 :L2
  :L8
  .line 177
    const/high16 v0, 0x41c00000
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->dp(F)I
    move-result v0
    goto/16 :L3
.end method

.method add(Landroid/service/notification/StatusBarNotification;)V
  .registers 12
  .prologue
    const/4 v2, 1
    const/4 v3, 0
  .line 405
    invoke-virtual { p1 }, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;
    move-result-object v0
    iget v0, v0, Landroid/app/Notification;->flags:I
    and-int/lit8 v0, v0, 2
    if-eqz v0, :L5
    move v1, v2
  :L0
  .line 406
    if-eqz v1, :L6
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->ongoing:Ljava/util/ArrayList;
    move-object v4, v0
  :L1
  .line 407
    if-eqz v1, :L7
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->ongoingItems:Landroid/widget/LinearLayout;
    move-object v1, v0
  :L2
  .line 408
    new-instance v5, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel$Entry;
    invoke-direct { v5 }, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel$Entry;-><init>()V
  .line 409
    iput-object p1, v5, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel$Entry;->sbn:Landroid/service/notification/StatusBarNotification;
  .line 410
    invoke-virtual { p0, p1, v1 }, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->makeRow(Landroid/service/notification/StatusBarNotification;Landroid/view/ViewGroup;)Landroid/view/View;
    move-result-object v0
    iput-object v0, v5, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel$Entry;->row:Landroid/view/View;
  .line 411
    iget-object v0, v5, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel$Entry;->row:Landroid/view/View;
    if-eqz v0, :L8
    move v0, v2
  :L3
    iput-boolean v0, v5, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel$Entry;->ok:Z
  .line 412
    iget-boolean v0, v5, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel$Entry;->ok:Z
    if-nez v0, :L9
  :L4
  .line 424
    return-void
  :L5
    move v1, v3
  .line 405
    goto :L0
  :L6
  .line 406
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->latest:Ljava/util/ArrayList;
    move-object v4, v0
    goto :L1
  :L7
  .line 407
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->latestItems:Landroid/widget/LinearLayout;
    move-object v1, v0
    goto :L2
  :L8
    move v0, v3
  .line 411
    goto :L3
  :L9
  .line 415
    invoke-virtual { v4 }, Ljava/util/ArrayList;->size()I
    move-result v2
  :L10
  .line 416
    invoke-virtual { v4 }, Ljava/util/ArrayList;->size()I
    move-result v0
    if-ge v3, v0, :L13
  .line 417
    invoke-virtual { v4, v3 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel$Entry;
    iget-object v0, v0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel$Entry;->sbn:Landroid/service/notification/StatusBarNotification;
    invoke-virtual { v0 }, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;
    move-result-object v0
    iget-wide v6, v0, Landroid/app/Notification;->when:J
    invoke-virtual { p1 }, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;
    move-result-object v0
    iget-wide v8, v0, Landroid/app/Notification;->when:J
    cmp-long v0, v6, v8
    if-lez v0, :L12
  :L11
  .line 422
    invoke-virtual { v4, v3, v5 }, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V
  .line 423
    iget-object v0, v5, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel$Entry;->row:Landroid/view/View;
    invoke-virtual { v1, v0, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;I)V
    goto :L4
  :L12
  .line 416
    add-int/lit8 v3, v3, 1
    goto :L10
  :L13
    move v3, v2
    goto :L11
.end method

.method public animateCollapse()V
  .registers 5
  .prologue
    const/4 v3, 1
  .line 610
    iget-boolean v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->expandedVisible:Z
    if-nez v0, :L1
  :L0
  .line 618
    return-void
  :L1
  .line 613
    iget-boolean v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->animating:Z
    if-eqz v0, :L3
    iget v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->animY:F
    float-to-int v0, v0
  :L2
  .line 615
    iput-boolean v3, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->expanded:Z
  .line 616
    const/4 v1, 0
    invoke-virtual { p0, v0, v1 }, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->prepareTracking(IZ)V
  .line 617
    const/high16 v1, 0xc4fa0000
    iget v2, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->physScale:F
    mul-float/2addr v1, v2
    invoke-virtual { p0, v0, v1, v3 }, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->performFling(IFZ)V
    goto :L0
  :L3
  .line 613
    iget v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->displayH:I
    add-int/lit8 v0, v0, -1
    goto :L2
.end method

.method public animateExpand()V
  .registers 5
  .prologue
    const/4 v3, 1
    const/4 v2, 0
  .line 602
    iget-boolean v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->expanded:Z
    if-eqz v0, :L1
  :L0
  .line 607
    return-void
  :L1
  .line 605
    invoke-virtual { p0, v2, v3 }, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->prepareTracking(IZ)V
  .line 606
    const/high16 v0, 0x44fa0000
    iget v1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->physScale:F
    mul-float/2addr v0, v1
    invoke-virtual { p0, v2, v0, v3 }, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->performFling(IFZ)V
    goto :L0
.end method

.method appLabel(Landroid/service/notification/StatusBarNotification;)Ljava/lang/CharSequence;
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L3
  .registers 6
  :L0
  .prologue
  .line 558
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-virtual { v0 }, Landroid/accessibilityservice/AccessibilityService;->getPackageManager()Landroid/content/pm/PackageManager;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-virtual { v1 }, Landroid/accessibilityservice/AccessibilityService;->getPackageManager()Landroid/content/pm/PackageManager;
    move-result-object v1
    invoke-virtual { p1 }, Landroid/service/notification/StatusBarNotification;->getPackageName()Ljava/lang/String;
    move-result-object v2
    const/4 v3, 0
    invoke-virtual { v1, v2, v3 }, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/content/pm/PackageManager;->getApplicationLabel(Landroid/content/pm/ApplicationInfo;)Ljava/lang/CharSequence;
  :L1
    move-result-object v0
  :L2
  .line 560
    return-object v0
  :L3
  .line 559
    move-exception v0
  .line 560
    invoke-virtual { p1 }, Landroid/service/notification/StatusBarNotification;->getPackageName()Ljava/lang/String;
    move-result-object v0
    goto :L2
.end method

.method public attach()V
  .catch Ljava/lang/Throwable; { :L2 .. :L3 } :L4
  .registers 7
  .prologue
  .line 333
    iget-boolean v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->attached:Z
    if-eqz v0, :L1
  :L0
  .line 351
    return-void
  :L1
  .line 336
    new-instance v0, Landroid/view/WindowManager$LayoutParams;
    iget v1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->panelW:I
    iget v2, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->panelH:I
    const/16 v3, 2032
    const/16 v4, 792
    const/4 v5, -3
    invoke-direct/range { v0 .. v5 }, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V
    iput-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->params:Landroid/view/WindowManager$LayoutParams;
  .line 337
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->params:Landroid/view/WindowManager$LayoutParams;
    const/16 v1, 51
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I
  .line 338
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->params:Landroid/view/WindowManager$LayoutParams;
    const/4 v1, 0
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->x:I
  .line 339
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->params:Landroid/view/WindowManager$LayoutParams;
    iget v1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->statusBarH:I
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->y:I
  .line 340
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->params:Landroid/view/WindowManager$LayoutParams;
    const-string v1, "H32PhonePanel"
    invoke-virtual { v0, v1 }, Landroid/view/WindowManager$LayoutParams;->setTitle(Ljava/lang/CharSequence;)V
  .line 341
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->wm:Landroid/view/WindowManager;
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->params:Landroid/view/WindowManager$LayoutParams;
    invoke-interface { v0, p0, v1 }, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 342
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->attached:Z
  :L2
  .line 344
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->svc:Landroid/accessibilityservice/AccessibilityService;
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->spnReceiver:Landroid/content/BroadcastReceiver;
    new-instance v2, Landroid/content/IntentFilter;
    const-string v3, "android.provider.Telephony.SPN_STRINGS_UPDATED"
    invoke-direct { v2, v3 }, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, v1, v2 }, Landroid/accessibilityservice/AccessibilityService;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
    move-result-object v0
  .line 345
    if-eqz v0, :L0
  .line 346
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->spnReceiver:Landroid/content/BroadcastReceiver;
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-virtual { v1, v2, v0 }, Landroid/content/BroadcastReceiver;->onReceive(Landroid/content/Context;Landroid/content/Intent;)V
  :L3
    goto :L0
  :L4
  .line 348
    move-exception v0
    goto :L0
.end method

.method public collapse()V
  .registers 1
  .prologue
  .line 383
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->animateCollapse()V
  .line 384
    return-void
.end method

.method computeGeometry()V
  .registers 6
  .prologue
    const/4 v1, 1
    const/4 v2, 0
  .line 273
    new-instance v3, Landroid/util/DisplayMetrics;
    invoke-direct { v3 }, Landroid/util/DisplayMetrics;-><init>()V
  .line 274
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->wm:Landroid/view/WindowManager;
    invoke-interface { v0 }, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;
    move-result-object v0
    invoke-virtual { v0, v3 }, Landroid/view/Display;->getRealMetrics(Landroid/util/DisplayMetrics;)V
  .line 275
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-virtual { v0 }, Landroid/accessibilityservice/AccessibilityService;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;
    move-result-object v0
    iget v0, v0, Landroid/content/res/Configuration;->orientation:I
    const/4 v4, 2
    if-ne v0, v4, :L2
    move v0, v1
  :L0
  .line 276
    iget-object v4, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-static { v4 }, Lcom/techno/technoui/themes/honeycomb/statusbar/H32PhoneBar;->heightPx(Landroid/content/Context;)I
    move-result v4
    iput v4, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->statusBarH:I
  .line 277
    iget-object v4, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-static { v4 }, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->isNavBarEnabled(Landroid/content/Context;)Z
    move-result v4
  .line 278
    if-eqz v4, :L4
  .line 279
    if-eqz v0, :L3
  .line 280
    iget v0, v3, Landroid/util/DisplayMetrics;->widthPixels:I
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-static { v2, v1 }, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->navBarThicknessPx(Landroid/content/Context;Z)I
    move-result v1
    sub-int/2addr v0, v1
    iput v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->panelW:I
  .line 281
    iget v0, v3, Landroid/util/DisplayMetrics;->heightPixels:I
    iget v1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->statusBarH:I
    sub-int/2addr v0, v1
    iput v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->panelH:I
  :L1
  .line 290
    iget v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->statusBarH:I
    iget v1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->panelH:I
    add-int/2addr v0, v1
    iput v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->displayH:I
  .line 291
    const/high16 v0, 0x40a00000
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->dp(F)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->edgeBorder:I
  .line 292
    return-void
  :L2
    move v0, v2
  .line 275
    goto :L0
  :L3
  .line 283
    iget v0, v3, Landroid/util/DisplayMetrics;->widthPixels:I
    iput v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->panelW:I
  .line 284
    iget v0, v3, Landroid/util/DisplayMetrics;->heightPixels:I
    iget v1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->statusBarH:I
    sub-int/2addr v0, v1
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-static { v1, v2 }, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->navBarThicknessPx(Landroid/content/Context;Z)I
    move-result v1
    sub-int/2addr v0, v1
    iput v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->panelH:I
    goto :L1
  :L4
  .line 287
    iget v0, v3, Landroid/util/DisplayMetrics;->widthPixels:I
    iput v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->panelW:I
  .line 288
    iget v0, v3, Landroid/util/DisplayMetrics;->heightPixels:I
    iget v1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->statusBarH:I
    sub-int/2addr v0, v1
    iput v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->panelH:I
    goto :L1
.end method

.method defaultContent(Landroid/service/notification/StatusBarNotification;)Landroid/view/View;
  .registers 12
  .prologue
  .line 500
    invoke-virtual { p1 }, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;
    move-result-object v2
  .line 501
    iget-object v0, v2, Landroid/app/Notification;->extras:Landroid/os/Bundle;
    const-string v1, "android.title"
    invoke-virtual { v0, v1 }, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;)Ljava/lang/CharSequence;
    move-result-object v1
  .line 502
    iget-object v0, v2, Landroid/app/Notification;->extras:Landroid/os/Bundle;
    const-string v3, "android.text"
    invoke-virtual { v0, v3 }, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;)Ljava/lang/CharSequence;
    move-result-object v3
  .line 503
    new-instance v4, Landroid/widget/LinearLayout;
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-direct { v4, v0 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
  .line 504
    const/4 v0, 1
    invoke-virtual { v4, v0 }, Landroid/widget/LinearLayout;->setOrientation(I)V
  .line 505
    const/high16 v0, 0x40a00000
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->dp(F)I
    move-result v0
    const/high16 v5, 0x40e00000
    invoke-virtual { p0, v5 }, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->dp(F)I
    move-result v5
    const/4 v6, 0
    const/4 v7, 0
    invoke-virtual { v4, v0, v5, v6, v7 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 506
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;
    const/4 v5, -1
    const/4 v6, -1
    invoke-direct { v0, v5, v6 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v4, v0 }, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  .line 508
    new-instance v5, Landroid/widget/LinearLayout;
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-direct { v5, v0 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
  .line 509
    const/4 v0, 0
    const/high16 v6, 0x40400000
    invoke-virtual { p0, v6 }, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->dp(F)I
    move-result v6
    const/4 v7, 0
    const/4 v8, 0
    invoke-virtual { v5, v0, v6, v7, v8 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 510
    new-instance v6, Landroid/widget/ImageView;
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-direct { v6, v0 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
  .line 511
    sget-object v0, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;
    invoke-virtual { v6, v0 }, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V
  .line 512
    invoke-virtual { p0, p1 }, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->smallIcon(Landroid/service/notification/StatusBarNotification;)Landroid/graphics/drawable/Drawable;
    move-result-object v0
  .line 513
    if-nez v0, :L0
  .line 514
    const-string v0, "arrow_down_float"
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->res(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    move-result-object v0
  :L0
  .line 516
    invoke-virtual { v6, v0 }, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
  .line 517
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;
    const/high16 v7, 0x41c80000
    invoke-virtual { p0, v7 }, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->dp(F)I
    move-result v7
    const/high16 v8, 0x41c80000
    invoke-virtual { p0, v8 }, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->dp(F)I
    move-result v8
    invoke-direct { v0, v7, v8 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v5, v6, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 518
    const/high16 v0, 0x41900000
    const/high16 v6, 0xff000000
    const/4 v7, 1
    invoke-virtual { p0, v0, v6, v7 }, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->text(FIZ)Landroid/widget/TextView;
    move-result-object v6
  .line 519
    const/4 v0, 1
    invoke-virtual { v6, v0 }, Landroid/widget/TextView;->setSingleLine(Z)V
  .line 520
    sget-object v0, Landroid/text/TextUtils$TruncateAt;->MARQUEE:Landroid/text/TextUtils$TruncateAt;
    invoke-virtual { v6, v0 }, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V
  .line 521
    const/4 v0, 1
    invoke-virtual { v6, v0 }, Landroid/widget/TextView;->setHorizontalFadingEdgeEnabled(Z)V
  .line 522
    const/high16 v0, 0x40800000
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->dp(F)I
    move-result v0
    const/4 v7, 0
    const/4 v8, 0
    const/4 v9, 0
    invoke-virtual { v6, v0, v7, v8, v9 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 523
    if-eqz v1, :L3
    move-object v0, v1
  :L1
    invoke-virtual { v6, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 524
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v1, -1
    const/4 v7, -2
    const/high16 v8, 0x3f800000
    invoke-direct { v0, v1, v7, v8 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
    invoke-virtual { v5, v6, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 525
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v1, -1
    const/4 v6, -2
    invoke-direct { v0, v1, v6 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v4, v5, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 527
    new-instance v0, Landroid/widget/LinearLayout;
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-direct { v0, v1 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
  .line 528
    const/high16 v1, 0x41600000
    const/high16 v5, 0xff000000
    const/4 v6, 0
    invoke-virtual { p0, v1, v5, v6 }, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->text(FIZ)Landroid/widget/TextView;
    move-result-object v1
  .line 529
    const/4 v5, 1
    invoke-virtual { v1, v5 }, Landroid/widget/TextView;->setSingleLine(Z)V
  .line 530
    sget-object v5, Landroid/text/TextUtils$TruncateAt;->MARQUEE:Landroid/text/TextUtils$TruncateAt;
    invoke-virtual { v1, v5 }, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V
  .line 531
    const/4 v5, 1
    invoke-virtual { v1, v5 }, Landroid/widget/TextView;->setHorizontalFadingEdgeEnabled(Z)V
  .line 532
    const/high16 v5, 0x40800000
    invoke-virtual { p0, v5 }, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->dp(F)I
    move-result v5
    const/4 v6, 0
    const/4 v7, 0
    const/4 v8, 0
    invoke-virtual { v1, v5, v6, v7, v8 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 533
    invoke-virtual { v1, v3 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 534
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v5, -2
    const/4 v6, -2
    const/high16 v7, 0x3f800000
    invoke-direct { v3, v5, v6, v7 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
    invoke-virtual { v0, v1, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 535
    iget-wide v6, v2, Landroid/app/Notification;->when:J
    const-wide/16 v8, 0
    cmp-long v1, v6, v8
    if-eqz v1, :L2
  .line 536
    const/high16 v1, 0x41600000
    const/high16 v3, 0xff000000
    const/4 v5, 0
    invoke-virtual { p0, v1, v3, v5 }, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->text(FIZ)Landroid/widget/TextView;
    move-result-object v1
  .line 537
    const/4 v3, 1
    invoke-virtual { v1, v3 }, Landroid/widget/TextView;->setSingleLine(Z)V
  .line 538
    const/4 v3, 0
    const/4 v5, 0
    const/high16 v6, 0x40a00000
    invoke-virtual { p0, v6 }, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->dp(F)I
    move-result v6
    const/4 v7, 0
    invoke-virtual { v1, v3, v5, v6, v7 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 539
    iget-wide v2, v2, Landroid/app/Notification;->when:J
    invoke-virtual { p0, v2, v3 }, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->timeText(J)Ljava/lang/CharSequence;
    move-result-object v2
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 540
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v3, -2
    const/4 v5, -2
    invoke-direct { v2, v3, v5 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
  .line 541
    const/high16 v3, 0x40800000
    invoke-virtual { p0, v3 }, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->dp(F)I
    move-result v3
    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I
  .line 542
    invoke-virtual { v0, v1, v2 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  :L2
  .line 544
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v2, -1
    const/4 v3, -2
    invoke-direct { v1, v2, v3 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v4, v0, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 545
    return-object v4
  :L3
  .line 523
    invoke-virtual { p0, p1 }, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->appLabel(Landroid/service/notification/StatusBarNotification;)Ljava/lang/CharSequence;
    move-result-object v0
    goto/16 :L1
.end method

.method public detach()V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L6
  .catch Ljava/lang/Throwable; { :L2 .. :L3 } :L5
  .registers 3
  .prologue
  .line 354
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->handler:Landroid/os/Handler;
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->animateRunnable:Ljava/lang/Runnable;
    invoke-virtual { v0, v1 }, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V
  .line 355
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->handler:Landroid/os/Handler;
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->revealRunnable:Ljava/lang/Runnable;
    invoke-virtual { v0, v1 }, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V
  :L0
  .line 357
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->svc:Landroid/accessibilityservice/AccessibilityService;
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->spnReceiver:Landroid/content/BroadcastReceiver;
    invoke-virtual { v0, v1 }, Landroid/accessibilityservice/AccessibilityService;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
  :L1
  .line 361
    iget-boolean v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->attached:Z
    if-eqz v0, :L4
  :L2
  .line 363
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->wm:Landroid/view/WindowManager;
    invoke-interface { v0, p0 }, Landroid/view/WindowManager;->removeViewImmediate(Landroid/view/View;)V
  :L3
  .line 367
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->attached:Z
  :L4
  .line 369
    return-void
  :L5
  .line 364
    move-exception v0
    goto :L3
  :L6
  .line 358
    move-exception v0
    goto :L1
.end method

.method doAnimation()V
  .registers 5
  .prologue
    const/4 v2, 0
  .line 650
    iget-boolean v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->animating:Z
    if-eqz v0, :L0
  .line 651
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->incrementAnim()V
  .line 652
    iget v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->animY:F
    iget v1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->displayH:I
    add-int/lit8 v1, v1, -1
    int-to-float v1, v1
    cmpl-float v0, v0, v1
    if-ltz v0, :L1
  .line 653
    iput-boolean v2, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->animating:Z
  .line 654
    const/16 v0, -10001
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->updateExpandedViewPos(I)V
  .line 655
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->performExpand()V
  :L0
  .line 666
    return-void
  :L1
  .line 656
    iget v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->animY:F
    iget v1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->statusBarH:I
    int-to-float v1, v1
    cmpg-float v0, v0, v1
    if-gez v0, :L2
  .line 657
    iput-boolean v2, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->animating:Z
  .line 658
    invoke-virtual { p0, v2 }, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->updateExpandedViewPos(I)V
  .line 659
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->performCollapse()V
    goto :L0
  :L2
  .line 661
    iget v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->animY:F
    float-to-int v0, v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->updateExpandedViewPos(I)V
  .line 662
    iget-wide v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->curAnimationTime:J
    const-wide/16 v2, 16
    add-long/2addr v0, v2
    iput-wide v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->curAnimationTime:J
  .line 663
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->handler:Landroid/os/Handler;
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->animateRunnable:Ljava/lang/Runnable;
    iget-wide v2, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->curAnimationTime:J
    invoke-virtual { v0, v1, v2, v3 }, Landroid/os/Handler;->postAtTime(Ljava/lang/Runnable;J)Z
    goto :L0
.end method

.method doRevealAnimation()V
  .registers 5
  .prologue
  .line 688
    iget v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->closeH:I
    iget v1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->statusBarH:I
    add-int/2addr v0, v1
  .line 689
    iget-boolean v1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->animatingReveal:Z
    if-eqz v1, :L0
    iget-boolean v1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->animating:Z
    if-eqz v1, :L0
    iget v1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->animY:F
    int-to-float v2, v0
    cmpg-float v1, v1, v2
    if-gez v1, :L0
  .line 690
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->incrementAnim()V
  .line 691
    iget v1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->animY:F
    int-to-float v2, v0
    cmpl-float v1, v1, v2
    if-ltz v1, :L1
  .line 692
    int-to-float v0, v0
    iput v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->animY:F
  .line 693
    iget v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->animY:F
    float-to-int v0, v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->updateExpandedViewPos(I)V
  :L0
  .line 700
    return-void
  :L1
  .line 695
    iget v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->animY:F
    float-to-int v0, v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->updateExpandedViewPos(I)V
  .line 696
    iget-wide v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->curAnimationTime:J
    const-wide/16 v2, 16
    add-long/2addr v0, v2
    iput-wide v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->curAnimationTime:J
  .line 697
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->handler:Landroid/os/Handler;
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->revealRunnable:Ljava/lang/Runnable;
    iget-wide v2, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->curAnimationTime:J
    invoke-virtual { v0, v1, v2, v3 }, Landroid/os/Handler;->postAtTime(Ljava/lang/Runnable;J)Z
    goto :L0
.end method

.method dp(F)I
  .registers 3
  .prologue
  .line 102
    iget v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->density:F
    mul-float/2addr v0, p1
    invoke-static { v0 }, Ljava/lang/Math;->round(F)I
    move-result v0
    return v0
.end method

.method public expand()V
  .registers 1
  .prologue
  .line 379
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->animateExpand()V
  .line 380
    return-void
.end method

.method incrementAnim()V
  .registers 8
  .prologue
  .line 677
    invoke-static { }, Landroid/os/SystemClock;->uptimeMillis()J
    move-result-wide v0
  .line 678
    iget-wide v2, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->animLastTime:J
    sub-long v2, v0, v2
    long-to-float v2, v2
    const/high16 v3, 0x447a0000
    div-float/2addr v2, v3
  .line 679
    iget v3, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->animY:F
  .line 680
    iget v4, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->animVel:F
  .line 681
    iget v5, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->animAccel:F
  .line 682
    mul-float v6, v4, v2
    add-float/2addr v3, v6
    const/high16 v6, 0x3f000000
    mul-float/2addr v6, v5
    mul-float/2addr v6, v2
    mul-float/2addr v6, v2
    add-float/2addr v3, v6
    iput v3, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->animY:F
  .line 683
    mul-float/2addr v2, v5
    add-float/2addr v2, v4
    iput v2, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->animVel:F
  .line 684
    iput-wide v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->animLastTime:J
  .line 685
    return-void
.end method

.method public interceptTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 8
  .prologue
    const/4 v5, 0
    const/4 v0, 1
    const/4 v1, 0
  .line 777
    invoke-static { p0, p1 }, Lcom/techno/technoui/themes/common/notification/TapOpen;->intercept(Ljava/lang/Object;Landroid/view/MotionEvent;)Z
    move-result v2
    if-eqz v2, :L1
  :L0
  .line 831
    return v0
  :L1
  .line 780
    invoke-static { p1 }, Lcom/techno/technoui/themes/common/notification/FastSwipe;->track(Landroid/view/MotionEvent;)V
  .line 781
    iget v2, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->statusBarH:I
  .line 782
    mul-int/lit8 v3, v2, 2
  .line 783
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getAction()I
    move-result v4
  .line 784
    if-nez v4, :L9
  .line 785
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getRawY()F
    move-result v4
    float-to-int v4, v4
  .line 786
    iget-boolean v5, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->expanded:Z
    if-nez v5, :L7
  .line 787
    sub-int/2addr v2, v4
    iput v2, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->viewDelta:I
  :L2
  .line 792
    iget-boolean v2, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->expanded:Z
    if-nez v2, :L3
    if-lt v4, v3, :L4
  :L3
    iget-boolean v2, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->expanded:Z
    if-eqz v2, :L6
    iget v2, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->displayH:I
    sub-int/2addr v2, v3
    if-le v4, v2, :L6
  :L4
  .line 794
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getRawX()F
    move-result v2
    float-to-int v2, v2
  .line 795
    iget v3, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->edgeBorder:I
    if-lt v2, v3, :L6
    iget v3, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->panelW:I
    iget v5, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->edgeBorder:I
    sub-int/2addr v3, v5
    if-ge v2, v3, :L6
  .line 796
    iget-boolean v2, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->expanded:Z
    if-nez v2, :L8
  :L5
    invoke-virtual { p0, v4, v0 }, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->prepareTracking(IZ)V
  .line 797
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->velocityTracker:Landroid/view/VelocityTracker;
    invoke-virtual { v0, p1 }, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V
  :L6
    move v0, v1
  .line 831
    goto :L0
  :L7
  .line 790
    iget v2, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->trackingPosition:I
    iget v5, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->panelH:I
    add-int/2addr v2, v5
    sub-int/2addr v2, v4
    iput v2, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->viewDelta:I
    goto :L2
  :L8
    move v0, v1
  .line 796
    goto :L5
  :L9
  .line 800
    iget-boolean v3, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->tracking:Z
    if-eqz v3, :L6
  .line 801
    iget-object v3, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->velocityTracker:Landroid/view/VelocityTracker;
    invoke-virtual { v3, p1 }, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V
  .line 802
    iget v3, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->closeH:I
    add-int/2addr v2, v3
  .line 803
    const/4 v3, 2
    if-ne v4, v3, :L11
  .line 804
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getRawY()F
    move-result v0
    float-to-int v0, v0
  .line 805
    iget-boolean v3, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->animatingReveal:Z
    if-eqz v3, :L10
    if-lt v0, v2, :L6
  :L10
  .line 808
    iput-boolean v1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->animatingReveal:Z
  .line 809
    iget v2, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->viewDelta:I
    add-int/2addr v0, v2
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->updateExpandedViewPos(I)V
    goto :L6
  :L11
  .line 811
    if-eq v4, v0, :L12
    const/4 v2, 3
    if-ne v4, v2, :L6
  :L12
  .line 812
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->velocityTracker:Landroid/view/VelocityTracker;
    const/16 v3, 1000
    invoke-virtual { v2, v3 }, Landroid/view/VelocityTracker;->computeCurrentVelocity(I)V
  .line 813
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->velocityTracker:Landroid/view/VelocityTracker;
    invoke-virtual { v2 }, Landroid/view/VelocityTracker;->getYVelocity()F
    move-result v4
  .line 814
    cmpg-float v2, v4, v5
    if-gez v2, :L17
  :L13
  .line 815
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->velocityTracker:Landroid/view/VelocityTracker;
    invoke-virtual { v2 }, Landroid/view/VelocityTracker;->getXVelocity()F
    move-result v2
  .line 816
    cmpg-float v3, v2, v5
    if-gez v3, :L14
  .line 817
    neg-float v2, v2
  :L14
  .line 819
    const/high16 v3, 0x43160000
    iget v5, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->physScale:F
    mul-float/2addr v3, v5
  .line 820
    cmpl-float v5, v2, v3
    if-lez v5, :L15
    move v2, v3
  :L15
  .line 823
    float-to-double v4, v4
    float-to-double v2, v2
    invoke-static { v4, v5, v2, v3 }, Ljava/lang/Math;->hypot(DD)D
    move-result-wide v2
    double-to-float v2, v2
  .line 824
    if-eqz v0, :L18
  .line 825
    neg-float v0, v2
  :L16
  .line 827
    invoke-static { p1, v0 }, Lcom/techno/technoui/themes/common/notification/FastSwipe;->adjust(Landroid/view/MotionEvent;F)F
    move-result v0
  .line 828
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getRawY()F
    move-result v2
    float-to-int v2, v2
    invoke-virtual { p0, v2, v0, v1 }, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->performFling(IFZ)V
    goto :L6
  :L17
    move v0, v1
  .line 814
    goto :L13
  :L18
    move v0, v2
    goto :L16
.end method

.method public isOpen()Z
  .registers 2
  .prologue
  .line 372
    iget-boolean v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->expandedVisible:Z
    return v0
.end method

.method makeExpandedVisible()V
  .catch Ljava/lang/Throwable; { :L2 .. :L3 } :L4
  .registers 4
  .prologue
    const/4 v2, 1
  .line 586
    iget-boolean v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->expandedVisible:Z
    if-eqz v0, :L1
  :L0
  .line 599
    return-void
  :L1
  .line 589
    iput-boolean v2, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->expandedVisible:Z
  .line 590
    const/16 v0, -10000
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->updateExpandedViewPos(I)V
  .line 591
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->params:Landroid/view/WindowManager$LayoutParams;
    iget v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I
    and-int/lit8 v1, v1, -17
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I
  :L2
  .line 593
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->wm:Landroid/view/WindowManager;
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->params:Landroid/view/WindowManager$LayoutParams;
    invoke-interface { v0, p0, v1 }, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  :L3
  .line 597
    const/4 v0, 0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->setVisibility(I)V
  .line 598
    invoke-static { v2 }, Lcom/techno/technoui/themes/honeycomb/statusbar/H32PhoneBar;->panelVisible(Z)V
    goto :L0
  :L4
  .line 594
    move-exception v0
    goto :L3
.end method

.method makeRow(Landroid/service/notification/StatusBarNotification;Landroid/view/ViewGroup;)Landroid/view/View;
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L4
  .registers 10
  .prologue
    const/4 v0, 0
    const/4 v6, 1
    const/4 v4, 0
    const/4 v5, -1
  .line 443
    new-instance v1, Landroid/widget/LinearLayout;
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-direct { v1, v2 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
  .line 444
    invoke-virtual { v1, v6 }, Landroid/widget/LinearLayout;->setOrientation(I)V
  .line 445
    new-instance v2, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel$6;
    iget-object v3, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-direct { v2, p0, v3 }, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel$6;-><init>(Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;Landroid/content/Context;)V
  .line 451
    const-string v3, "status_bar_item_background"
    invoke-virtual { p0, v3 }, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->res(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    move-result-object v3
    invoke-virtual { v2, v3 }, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V
  .line 452
    invoke-virtual { v2, v6 }, Landroid/widget/FrameLayout;->setFocusable(Z)V
  .line 453
    invoke-virtual { v2, v6 }, Landroid/widget/FrameLayout;->setClickable(Z)V
  .line 454
    const/high16 v3, 0x40c00000
    invoke-virtual { p0, v3 }, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->sp(F)I
    move-result v3
    invoke-virtual { v2, v4, v4, v3, v4 }, Landroid/widget/FrameLayout;->setPadding(IIII)V
  .line 455
    const/high16 v3, 0x60000
    invoke-virtual { v2, v3 }, Landroid/widget/FrameLayout;->setDescendantFocusability(I)V
  .line 456
    invoke-virtual { p1 }, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;
    move-result-object v3
    iget-object v3, v3, Landroid/app/Notification;->contentIntent:Landroid/app/PendingIntent;
  .line 457
    new-instance v4, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel$7;
    invoke-direct { v4, p0, v3, p1 }, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel$7;-><init>(Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;Landroid/app/PendingIntent;Landroid/service/notification/StatusBarNotification;)V
    invoke-virtual { v2, v4 }, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 478
    invoke-virtual { p1 }, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;
    move-result-object v3
    iget-object v3, v3, Landroid/app/Notification;->contentView:Landroid/widget/RemoteViews;
  .line 479
    if-eqz v3, :L2
  :L0
  .line 481
    iget-object v4, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-virtual { v3, v4, v2 }, Landroid/widget/RemoteViews;->apply(Landroid/content/Context;Landroid/view/ViewGroup;)Landroid/view/View;
  :L1
    move-result-object v0
  :L2
  .line 486
    if-nez v0, :L3
  .line 487
    invoke-virtual { p0, p1 }, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->defaultContent(Landroid/service/notification/StatusBarNotification;)Landroid/view/View;
    move-result-object v0
  :L3
  .line 489
    invoke-virtual { v2, v0 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V
  .line 490
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;
    const/high16 v3, 0x42800000
    invoke-virtual { p0, v3 }, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->sp(F)I
    move-result v3
    invoke-direct { v0, v5, v3 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v1, v2, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 491
    new-instance v0, Landroid/view/View;
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-direct { v0, v2 }, Landroid/view/View;-><init>(Landroid/content/Context;)V
  .line 492
    const-string v2, "divider_horizontal_bright"
    invoke-virtual { p0, v2 }, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->res(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    move-result-object v2
    invoke-virtual { v0, v2 }, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V
  .line 493
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v3, -2
    invoke-direct { v2, v5, v3 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v1, v0, v2 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 494
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;
    const/high16 v2, 0x42820000
    invoke-virtual { p0, v2 }, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->sp(F)I
    move-result v2
    invoke-direct { v0, v5, v2 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v1, v0 }, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  .line 495
    return-object v1
  :L4
  .line 482
    move-exception v3
    goto :L2
.end method

.method performCollapse()V
  .catch Ljava/lang/Throwable; { :L2 .. :L3 } :L4
  .registers 4
  .prologue
    const/4 v2, 0
  .line 630
    iget-boolean v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->expandedVisible:Z
    if-nez v0, :L1
  :L0
  .line 647
    return-void
  :L1
  .line 633
    iput-boolean v2, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->expandedVisible:Z
  .line 634
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->params:Landroid/view/WindowManager$LayoutParams;
    iget v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I
    or-int/lit8 v1, v1, 16
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I
  :L2
  .line 636
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->wm:Landroid/view/WindowManager;
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->params:Landroid/view/WindowManager$LayoutParams;
    invoke-interface { v0, p0, v1 }, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  :L3
  .line 640
    const/16 v0, 8
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->setVisibility(I)V
  .line 641
    invoke-static { v2 }, Lcom/techno/technoui/themes/honeycomb/statusbar/H32PhoneBar;->panelVisible(Z)V
  .line 642
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->scroll:Landroid/widget/ScrollView;
    invoke-virtual { v0, v2, v2 }, Landroid/widget/ScrollView;->scrollTo(II)V
  .line 643
    iget-boolean v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->expanded:Z
    if-eqz v0, :L0
  .line 646
    iput-boolean v2, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->expanded:Z
    goto :L0
  :L4
  .line 637
    move-exception v0
    goto :L3
.end method

.method performExpand()V
  .registers 2
  .prologue
  .line 621
    iget-boolean v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->expanded:Z
    if-eqz v0, :L1
  :L0
  .line 627
    return-void
  :L1
  .line 624
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->expanded:Z
  .line 625
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->makeExpandedVisible()V
  .line 626
    const/16 v0, -10001
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->updateExpandedViewPos(I)V
    goto :L0
.end method

.method performFling(IFZ)V
  .registers 11
  .prologue
    const/high16 v6, 0x44fa0000
    const/high16 v5, 0xc4fa0000
    const/4 v4, 0
  .line 731
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->animatingReveal:Z
  .line 732
    iget v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->displayH:I
    int-to-float v0, v0
    iput v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->displayHeight:F
  .line 733
    int-to-float v0, p1
    iput v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->animY:F
  .line 734
    iput p2, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->animVel:F
  .line 735
    const/high16 v0, 0x43480000
    iget v1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->physScale:F
    mul-float/2addr v0, v1
  .line 736
    iget-boolean v1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->expanded:Z
    if-eqz v1, :L3
  .line 737
    if-nez p3, :L2
    cmpl-float v1, p2, v0
    if-gtz v1, :L0
    int-to-float v1, p1
    iget v2, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->displayHeight:F
    const/high16 v3, 0x41c80000
    sub-float/2addr v2, v3
    cmpl-float v1, v1, v2
    if-lez v1, :L2
    neg-float v0, v0
    cmpl-float v0, p2, v0
    if-lez v0, :L2
  :L0
  .line 739
    iget v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->physScale:F
    mul-float/2addr v0, v6
    iput v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->animAccel:F
  .line 740
    cmpg-float v0, p2, v4
    if-gez v0, :L1
  .line 741
    iput v4, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->animVel:F
  :L1
  .line 762
    invoke-static { }, Landroid/os/SystemClock;->uptimeMillis()J
    move-result-wide v0
  .line 763
    iput-wide v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->animLastTime:J
  .line 764
    const-wide/16 v2, 16
    add-long/2addr v0, v2
    iput-wide v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->curAnimationTime:J
  .line 765
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->animating:Z
  .line 766
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->handler:Landroid/os/Handler;
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->animateRunnable:Ljava/lang/Runnable;
    invoke-virtual { v0, v1 }, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V
  .line 767
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->handler:Landroid/os/Handler;
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->revealRunnable:Ljava/lang/Runnable;
    invoke-virtual { v0, v1 }, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V
  .line 768
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->handler:Landroid/os/Handler;
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->animateRunnable:Ljava/lang/Runnable;
    iget-wide v2, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->curAnimationTime:J
    invoke-virtual { v0, v1, v2, v3 }, Landroid/os/Handler;->postAtTime(Ljava/lang/Runnable;J)Z
  .line 769
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->stopTracking()V
  .line 770
    return-void
  :L2
  .line 744
    iget v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->physScale:F
    mul-float/2addr v0, v5
    iput v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->animAccel:F
  .line 745
    cmpl-float v0, p2, v4
    if-lez v0, :L1
  .line 746
    iput v4, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->animVel:F
    goto :L1
  :L3
  .line 750
    if-nez p3, :L4
    cmpl-float v1, p2, v0
    if-gtz v1, :L4
    int-to-float v1, p1
    iget v2, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->displayHeight:F
    const/high16 v3, 0x40000000
    div-float/2addr v2, v3
    cmpl-float v1, v1, v2
    if-lez v1, :L5
    neg-float v0, v0
    cmpl-float v0, p2, v0
    if-lez v0, :L5
  :L4
  .line 751
    iget v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->physScale:F
    mul-float/2addr v0, v6
    iput v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->animAccel:F
  .line 752
    cmpg-float v0, p2, v4
    if-gez v0, :L1
  .line 753
    iput v4, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->animVel:F
    goto :L1
  :L5
  .line 756
    iget v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->physScale:F
    mul-float/2addr v0, v5
    iput v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->animAccel:F
  .line 757
    cmpl-float v0, p2, v4
    if-lez v0, :L1
  .line 758
    iput v4, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->animVel:F
    goto :L1
.end method

.method prepareTracking(IZ)V
  .registers 8
  .prologue
    const/4 v4, 1
  .line 703
    iput-boolean v4, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->tracking:Z
  .line 704
    invoke-static { }, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->velocityTracker:Landroid/view/VelocityTracker;
  .line 705
    if-eqz p2, :L1
  .line 706
    const/high16 v0, 0x44fa0000
    iget v1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->physScale:F
    mul-float/2addr v0, v1
    iput v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->animAccel:F
  .line 707
    const/high16 v0, 0x43480000
    iget v1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->physScale:F
    mul-float/2addr v0, v1
    iput v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->animVel:F
  .line 708
    iget v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->statusBarH:I
    int-to-float v0, v0
    iput v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->animY:F
  .line 709
    iget v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->animY:F
    float-to-int v0, v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->updateExpandedViewPos(I)V
  .line 710
    iput-boolean v4, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->animating:Z
  .line 711
    iput-boolean v4, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->animatingReveal:Z
  .line 712
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->handler:Landroid/os/Handler;
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->animateRunnable:Ljava/lang/Runnable;
    invoke-virtual { v0, v1 }, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V
  .line 713
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->handler:Landroid/os/Handler;
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->revealRunnable:Ljava/lang/Runnable;
    invoke-virtual { v0, v1 }, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V
  .line 714
    invoke-static { }, Landroid/os/SystemClock;->uptimeMillis()J
    move-result-wide v0
  .line 715
    iput-wide v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->animLastTime:J
  .line 716
    const-wide/16 v2, 16
    add-long/2addr v0, v2
    iput-wide v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->curAnimationTime:J
  .line 717
    iput-boolean v4, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->animating:Z
  .line 718
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->handler:Landroid/os/Handler;
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->revealRunnable:Ljava/lang/Runnable;
    iget-wide v2, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->curAnimationTime:J
    invoke-virtual { v0, v1, v2, v3 }, Landroid/os/Handler;->postAtTime(Ljava/lang/Runnable;J)Z
  .line 719
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->makeExpandedVisible()V
  :L0
  .line 728
    return-void
  :L1
  .line 722
    iget-boolean v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->animating:Z
    if-eqz v0, :L2
  .line 723
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->animating:Z
  .line 724
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->handler:Landroid/os/Handler;
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->animateRunnable:Ljava/lang/Runnable;
    invoke-virtual { v0, v1 }, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V
  :L2
  .line 726
    iget v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->viewDelta:I
    add-int/2addr v0, p1
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->updateExpandedViewPos(I)V
    goto :L0
.end method

.method res(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
  .catch Ljava/lang/Throwable; { :L0 .. :L3 } :L4
  .registers 7
  .prologue
    const/4 v0, 0
  :L0
  .line 111
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-virtual { v1 }, Landroid/accessibilityservice/AccessibilityService;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v3, "h32p_"
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    const-string v3, "drawable"
    iget-object v4, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-virtual { v4 }, Landroid/accessibilityservice/AccessibilityService;->getPackageName()Ljava/lang/String;
    move-result-object v4
    invoke-virtual { v1, v2, v3, v4 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v1
  .line 112
    if-nez v1, :L2
  :L1
  .line 114
    return-object v0
  :L2
  .line 112
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-virtual { v2 }, Landroid/accessibilityservice/AccessibilityService;->getResources()Landroid/content/res/Resources;
    move-result-object v2
    invoke-virtual { v2, v1 }, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;
  :L3
    move-result-object v0
    goto :L1
  :L4
  .line 113
    move-exception v1
    goto :L1
.end method

.method setAreThereNotifications()V
  .registers 9
  .prologue
    const/16 v6, 8
    const/4 v2, 1
    const/4 v3, 0
  .line 427
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->ongoing:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->isEmpty()Z
    move-result v0
    if-nez v0, :L4
    move v1, v2
  :L0
  .line 428
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->latest:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->isEmpty()Z
    move-result v0
    if-nez v0, :L5
    move v4, v2
  :L1
  .line 430
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->latest:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v7
    move v5, v3
  :L2
    invoke-interface { v7 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L6
    invoke-interface { v7 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel$Entry;
  .line 431
    iget-object v0, v0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel$Entry;->sbn:Landroid/service/notification/StatusBarNotification;
    invoke-virtual { v0 }, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;
    move-result-object v0
    iget v0, v0, Landroid/app/Notification;->flags:I
    and-int/lit8 v0, v0, 32
    if-nez v0, :L15
    move v0, v2
  :L3
    move v5, v0
  .line 434
    goto :L2
  :L4
    move v1, v3
  .line 427
    goto :L0
  :L5
    move v4, v3
  .line 428
    goto :L1
  :L6
  .line 435
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->clearButton:Landroid/widget/TextView;
    if-eqz v5, :L12
    move v0, v3
  :L7
    invoke-virtual { v2, v0 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 436
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->ongoingTitle:Landroid/widget/TextView;
    if-eqz v1, :L13
    move v0, v3
  :L8
    invoke-virtual { v2, v0 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 437
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->latestTitle:Landroid/widget/TextView;
    if-eqz v4, :L14
    move v0, v3
  :L9
    invoke-virtual { v2, v0 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 438
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->noNotificationsTitle:Landroid/widget/TextView;
    if-nez v1, :L10
    if-eqz v4, :L11
  :L10
    move v3, v6
  :L11
    invoke-virtual { v0, v3 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 439
    return-void
  :L12
  .line 435
    const/4 v0, 4
    goto :L7
  :L13
    move v0, v6
  .line 436
    goto :L8
  :L14
    move v0, v6
  .line 437
    goto :L9
  :L15
    move v0, v5
    goto :L3
.end method

.method public setNotifications([Landroid/service/notification/StatusBarNotification;)V
  .registers 5
  .prologue
  .line 388
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->ongoingItems:Landroid/widget/LinearLayout;
    invoke-virtual { v0 }, Landroid/widget/LinearLayout;->removeAllViews()V
  .line 389
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->latestItems:Landroid/widget/LinearLayout;
    invoke-virtual { v0 }, Landroid/widget/LinearLayout;->removeAllViews()V
  .line 390
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->ongoing:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->clear()V
  .line 391
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->latest:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->clear()V
  .line 392
    if-eqz p1, :L2
  .line 393
    array-length v1, p1
    const/4 v0, 0
  :L0
    if-ge v0, v1, :L2
    aget-object v2, p1, v0
  .line 394
    if-eqz v2, :L1
  .line 395
    invoke-virtual { p0, v2 }, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->add(Landroid/service/notification/StatusBarNotification;)V
  :L1
  .line 393
    add-int/lit8 v0, v0, 1
    goto :L0
  :L2
  .line 399
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->setAreThereNotifications()V
  .line 400
    invoke-static { p0 }, Lcom/techno/technoui/settings/customfont/Fonts;->apply(Landroid/view/View;)V
  .line 401
    return-void
.end method

.method smallIcon(Landroid/service/notification/StatusBarNotification;)Landroid/graphics/drawable/Drawable;
  .catch Ljava/lang/Throwable; { :L0 .. :L4 } :L5
  .registers 7
  .prologue
    const/4 v1, 0
  :L0
  .line 567
    invoke-virtual { p1 }, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/app/Notification;->getSmallIcon()Landroid/graphics/drawable/Icon;
    move-result-object v0
  .line 568
    if-nez v0, :L2
    move-object v0, v1
  :L1
  .line 580
    return-object v0
  :L2
  .line 571
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-virtual { p1 }, Landroid/service/notification/StatusBarNotification;->getPackageName()Ljava/lang/String;
    move-result-object v3
    const/4 v4, 2
    invoke-virtual { v2, v3, v4 }, Landroid/accessibilityservice/AccessibilityService;->createPackageContext(Ljava/lang/String;I)Landroid/content/Context;
    move-result-object v2
  .line 572
    invoke-virtual { v0, v2 }, Landroid/graphics/drawable/Icon;->loadDrawable(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;
    move-result-object v0
  .line 573
    if-eqz v0, :L1
  .line 574
    invoke-virtual { p1 }, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;
    move-result-object v2
    iget v2, v2, Landroid/app/Notification;->color:I
  .line 575
    invoke-virtual { v0 }, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;
    move-result-object v0
  .line 576
    if-eqz v2, :L6
  :L3
    sget-object v3, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;
    invoke-virtual { v0, v2, v3 }, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V
  :L4
    goto :L1
  :L5
  .line 579
    move-exception v0
    move-object v0, v1
  .line 580
    goto :L1
  :L6
  .line 576
    const v2, -11184811
    goto :L3
.end method

.method sp(F)I
  .registers 3
  .prologue
  .line 106
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-virtual { v0 }, Landroid/accessibilityservice/AccessibilityService;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v0
    iget v0, v0, Landroid/util/DisplayMetrics;->scaledDensity:F
    mul-float/2addr v0, p1
    invoke-static { v0 }, Ljava/lang/Math;->round(F)I
    move-result v0
    return v0
.end method

.method stopTracking()V
  .registers 2
  .prologue
  .line 669
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->tracking:Z
  .line 670
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->velocityTracker:Landroid/view/VelocityTracker;
    if-eqz v0, :L0
  .line 671
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->velocityTracker:Landroid/view/VelocityTracker;
    invoke-virtual { v0 }, Landroid/view/VelocityTracker;->recycle()V
  .line 672
    const/4 v0, 0
    iput-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->velocityTracker:Landroid/view/VelocityTracker;
  :L0
  .line 674
    return-void
.end method

.method text(FIZ)Landroid/widget/TextView;
  .registers 7
  .prologue
  .line 119
    new-instance v1, Landroid/widget/TextView;
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-direct { v1, v0 }, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
  .line 120
    const/4 v0, 2
    invoke-virtual { v1, v0, p1 }, Landroid/widget/TextView;->setTextSize(IF)V
  .line 121
    invoke-virtual { v1, p2 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 122
    sget-object v2, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;
    if-eqz p3, :L1
    const/4 v0, 1
  :L0
    invoke-virtual { v1, v2, v0 }, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V
  .line 123
    return-object v1
  :L1
  .line 122
    const/4 v0, 0
    goto :L0
.end method

.method timeText(J)Ljava/lang/CharSequence;
  .registers 6
  .prologue
  .line 549
    new-instance v0, Ljava/util/Date;
    invoke-direct { v0, p1, p2 }, Ljava/util/Date;-><init>(J)V
  .line 550
    invoke-static { p1, p2 }, Landroid/text/format/DateUtils;->isToday(J)Z
    move-result v1
    if-eqz v1, :L1
  .line 551
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-static { v1 }, Landroid/text/format/DateFormat;->getTimeFormat(Landroid/content/Context;)Ljava/text/DateFormat;
    move-result-object v1
    invoke-virtual { v1, v0 }, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;
    move-result-object v0
  :L0
  .line 553
    return-object v0
  :L1
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-static { v1 }, Landroid/text/format/DateFormat;->getDateFormat(Landroid/content/Context;)Ljava/text/DateFormat;
    move-result-object v1
    invoke-virtual { v1, v0 }, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;
    move-result-object v0
    goto :L0
.end method

.method title(Ljava/lang/String;)Landroid/widget/TextView;
  .registers 6
  .prologue
    const/4 v3, 0
  .line 265
    const/high16 v0, 0x41600000
    const/4 v1, -1
    const/4 v2, 1
    invoke-virtual { p0, v0, v1, v2 }, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->text(FIZ)Landroid/widget/TextView;
    move-result-object v0
  .line 266
    const-string v1, "title_bar_portrait"
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->res(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V
  .line 267
    const/high16 v1, 0x40a00000
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->dp(F)I
    move-result v1
    invoke-virtual { v0, v1, v3, v3, v3 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 268
    invoke-virtual { v0, p1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 269
    return-object v0
.end method

.method updateExpandedViewPos(I)V
  .registers 5
  .prologue
  .line 835
    iget v1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->statusBarH:I
  .line 836
    iget v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->displayH:I
  .line 838
    iget-boolean v2, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->expandedVisible:Z
    if-nez v2, :L1
  .line 839
    neg-int v0, v0
    iput v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->trackingPosition:I
  .line 840
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->slider:Landroid/widget/FrameLayout;
    iget v1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->panelH:I
    neg-int v1, v1
    int-to-float v1, v1
    invoke-virtual { v0, v1 }, Landroid/widget/FrameLayout;->setTranslationY(F)V
  :L0
  .line 859
    return-void
  :L1
  .line 844
    const/16 v2, -10001
    if-ne p1, v2, :L3
    move v0, v1
  :L2
  .line 856
    iput v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->trackingPosition:I
  .line 858
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->slider:Landroid/widget/FrameLayout;
    sub-int/2addr v0, v1
    int-to-float v0, v0
    invoke-virtual { v2, v0 }, Landroid/widget/FrameLayout;->setTranslationY(F)V
    goto :L0
  :L3
  .line 846
    const/16 v2, -10000
    if-ne p1, v2, :L4
  .line 847
    iget v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->trackingPosition:I
    goto :L2
  :L4
  .line 849
    if-gt p1, v0, :L6
  :L5
  .line 854
    sub-int/2addr v0, v1
    sub-int v0, p1, v0
    goto :L2
  :L6
    move p1, v0
  .line 852
    goto :L5
.end method

.method updateNetworkName(ZLjava/lang/String;ZLjava/lang/String;)V
  .catch Ljava/lang/Throwable; { :L3 .. :L4 } :L9
  .registers 10
  .prologue
    const/4 v1, 1
  .line 304
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3 }, Ljava/lang/StringBuilder;-><init>()V
  .line 305
    const/4 v2, 0
  .line 306
    if-eqz p3, :L0
    if-eqz p4, :L0
  .line 307
    invoke-virtual { v3, p4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move v2, v1
  :L0
  .line 310
    if-eqz p1, :L2
    if-eqz p2, :L2
  .line 311
    if-eqz v2, :L1
  .line 312
    const/16 v0, 10
    invoke-virtual { v3, v0 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  :L1
  .line 314
    invoke-virtual { v3, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move v2, v1
  :L2
  .line 317
    if-nez v2, :L6
  :L3
  .line 319
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->svc:Landroid/accessibilityservice/AccessibilityService;
    const-string v4, "phone"
    invoke-virtual { v0, v4 }, Landroid/accessibilityservice/AccessibilityService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/telephony/TelephonyManager;
    invoke-virtual { v0 }, Landroid/telephony/TelephonyManager;->getNetworkOperatorName()Ljava/lang/String;
    move-result-object v0
  .line 320
    if-eqz v0, :L10
    invoke-virtual { v0 }, Ljava/lang/String;->length()I
    move-result v4
    if-lez v4, :L10
  .line 321
    invoke-virtual { v3, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  :L4
    move v0, v1
  :L5
    move v2, v0
  :L6
  .line 328
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32PhonePanel;->carrier:Landroid/widget/TextView;
    if-eqz v2, :L8
    invoke-virtual { v3 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
  :L7
    invoke-virtual { v1, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 329
    return-void
  :L8
  .line 328
    const-string v0, "(No service)"
    goto :L7
  :L9
  .line 324
    move-exception v0
    goto :L6
  :L10
    move v0, v2
    goto :L5
.end method
