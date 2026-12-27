.class public Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;
.super Landroid/widget/FrameLayout;
.source "G23Panel.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/techno/technoui/themes/gingerbread/notification/G23Panel$Entry;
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
      "Lcom/techno/technoui/themes/gingerbread/notification/G23Panel$Entry;",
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
      "Lcom/techno/technoui/themes/gingerbread/notification/G23Panel$Entry;",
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

.field final scroll:Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;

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
  .registers 13
  .prologue
    const/high16 v10, 0x3f800000
    const/4 v9, 1
    const/4 v8, 0
    const/4 v7, -2
    const/4 v6, -1
  .line 128
    invoke-direct { p0, p1 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
  .line 56
    new-instance v0, Landroid/os/Handler;
    invoke-direct { v0 }, Landroid/os/Handler;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->handler:Landroid/os/Handler;
  .line 78
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->ongoing:Ljava/util/ArrayList;
  .line 79
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->latest:Ljava/util/ArrayList;
  .line 87
    new-instance v0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel$1;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel$1;-><init>(Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->animateRunnable:Ljava/lang/Runnable;
  .line 93
    new-instance v0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel$2;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel$2;-><init>(Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->revealRunnable:Ljava/lang/Runnable;
  .line 277
    new-instance v0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel$5;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel$5;-><init>(Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->spnReceiver:Landroid/content/BroadcastReceiver;
  .line 129
    iput-object p1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->svc:Landroid/accessibilityservice/AccessibilityService;
  .line 130
    const-string v0, "window"
    invoke-virtual { p1, v0 }, Landroid/accessibilityservice/AccessibilityService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/view/WindowManager;
    iput-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->wm:Landroid/view/WindowManager;
  .line 131
    invoke-virtual { p1 }, Landroid/accessibilityservice/AccessibilityService;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v0
    iget v0, v0, Landroid/util/DisplayMetrics;->density:F
    iput v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->density:F
  .line 132
    iget v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->density:F
    const/high16 v1, 0x3fc00000
    div-float/2addr v0, v1
    iput v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->physScale:F
  .line 133
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->computeGeometry()V
  .line 134
    const/16 v0, 8
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->setVisibility(I)V
  .line 136
    new-instance v0, Landroid/widget/FrameLayout;
    invoke-direct { v0, p1 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->slider:Landroid/widget/FrameLayout;
  .line 137
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->slider:Landroid/widget/FrameLayout;
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;
    invoke-direct { v1, v6, v6 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-virtual { p0, v0, v1 }, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 140
    new-instance v0, Landroid/widget/LinearLayout;
    invoke-direct { v0, p1 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
  .line 141
    invoke-virtual { v0, v9 }, Landroid/widget/LinearLayout;->setOrientation(I)V
  .line 142
    new-instance v1, Landroid/view/View;
    invoke-direct { v1, p1 }, Landroid/view/View;-><init>(Landroid/content/Context;)V
  .line 143
    const v2, -14606047
    invoke-virtual { v1, v2 }, Landroid/view/View;->setBackgroundColor(I)V
  .line 144
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v2, v6, v8, v10 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
    invoke-virtual { v0, v1, v2 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 145
    new-instance v1, Landroid/widget/ImageView;
    invoke-direct { v1, p1 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
    iput-object v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->closeView:Landroid/widget/ImageView;
  .line 146
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->closeView:Landroid/widget/ImageView;
    sget-object v2, Landroid/widget/ImageView$ScaleType;->FIT_XY:Landroid/widget/ImageView$ScaleType;
    invoke-virtual { v1, v2 }, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V
  .line 147
    const-string v1, "status_bar_close_on"
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->res(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    move-result-object v1
  .line 148
    iget-object v2, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->closeView:Landroid/widget/ImageView;
    invoke-virtual { v2, v1 }, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
  .line 149
    iget-object v2, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->closeView:Landroid/widget/ImageView;
    new-instance v3, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel$3;
    invoke-direct { v3, p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel$3;-><init>(Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;)V
    invoke-virtual { v2, v3 }, Landroid/widget/ImageView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V
  .line 157
    iget-object v2, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->closeView:Landroid/widget/ImageView;
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v3, v6, v7 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v0, v2, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 158
    iget-object v2, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->slider:Landroid/widget/FrameLayout;
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;
    invoke-direct { v3, v6, v6 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v2, v0, v3 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 159
    if-eqz v1, :L3
    invoke-virtual { v1 }, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I
    move-result v0
  :L0
    iput v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->closeH:I
  .line 162
    new-instance v0, Landroid/widget/LinearLayout;
    invoke-direct { v0, p1 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->expandedView:Landroid/widget/LinearLayout;
  .line 163
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->expandedView:Landroid/widget/LinearLayout;
    invoke-virtual { v0, v9 }, Landroid/widget/LinearLayout;->setOrientation(I)V
  .line 164
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;
    invoke-direct { v0, v6, v6 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
  .line 165
    iget v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->closeH:I
    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I
  .line 166
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->slider:Landroid/widget/FrameLayout;
    iget-object v2, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->expandedView:Landroid/widget/LinearLayout;
    invoke-virtual { v1, v2, v0 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 169
    new-instance v0, Landroid/widget/LinearLayout;
    invoke-direct { v0, p1 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
  .line 170
    invoke-virtual { v0, v8 }, Landroid/widget/LinearLayout;->setOrientation(I)V
  .line 171
    const-string v1, "title_bar_portrait"
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->res(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V
  .line 172
    new-instance v1, Landroid/graphics/Rect;
    invoke-direct { v1 }, Landroid/graphics/Rect;-><init>()V
  .line 173
    invoke-virtual { v0 }, Landroid/widget/LinearLayout;->getBackground()Landroid/graphics/drawable/Drawable;
    move-result-object v2
    if-eqz v2, :L1
  .line 174
    invoke-virtual { v0 }, Landroid/widget/LinearLayout;->getBackground()Landroid/graphics/drawable/Drawable;
    move-result-object v2
    invoke-virtual { v2, v1 }, Landroid/graphics/drawable/Drawable;->getPadding(Landroid/graphics/Rect;)Z
  :L1
  .line 176
    iget v2, v1, Landroid/graphics/Rect;->left:I
    iget v3, v1, Landroid/graphics/Rect;->top:I
    const/high16 v4, 0x40400000
    invoke-virtual { p0, v4 }, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->dp(F)I
    move-result v4
    add-int/2addr v3, v4
    iget v4, v1, Landroid/graphics/Rect;->right:I
    const/high16 v5, 0x40400000
    invoke-virtual { p0, v5 }, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->dp(F)I
    move-result v5
    add-int/2addr v4, v5
    iget v1, v1, Landroid/graphics/Rect;->bottom:I
    const/high16 v5, 0x40a00000
    invoke-virtual { p0, v5 }, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->dp(F)I
    move-result v5
    add-int/2addr v1, v5
    invoke-virtual { v0, v2, v3, v4, v1 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 177
    const/high16 v1, 0x41b00000
    const v2, -2105377
    invoke-virtual { p0, v1, v2, v8 }, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->text(FIZ)Landroid/widget/TextView;
    move-result-object v1
    iput-object v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->carrier:Landroid/widget/TextView;
  .line 178
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->carrier:Landroid/widget/TextView;
    const/high16 v2, 0x40800000
    invoke-virtual { p0, v2 }, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->dp(F)I
    move-result v2
    invoke-virtual { p0, v10 }, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->dp(F)I
    move-result v3
    invoke-virtual { v1, v2, v8, v8, v3 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 179
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v1, v8, v7, v10 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
  .line 180
    invoke-virtual { p0, v10 }, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->dp(F)I
    move-result v2
    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I
  .line 181
    const/high16 v2, 0x40a00000
    invoke-virtual { p0, v2 }, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->dp(F)I
    move-result v2
    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I
  .line 182
    const/16 v2, 16
    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->gravity:I
  .line 183
    iget-object v2, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->carrier:Landroid/widget/TextView;
    invoke-virtual { v0, v2, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 184
    const/high16 v1, 0x41600000
    const/high16 v2, 0xff000000
    invoke-virtual { p0, v1, v2, v8 }, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->text(FIZ)Landroid/widget/TextView;
    move-result-object v1
    iput-object v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->clearButton:Landroid/widget/TextView;
  .line 185
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->clearButton:Landroid/widget/TextView;
    const-string v2, "Clear"
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 186
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->clearButton:Landroid/widget/TextView;
    const/16 v2, 17
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setGravity(I)V
  .line 187
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->clearButton:Landroid/widget/TextView;
    const-string v2, "btn_default_small"
    invoke-virtual { p0, v2 }, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->res(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    move-result-object v2
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V
  .line 188
    new-instance v1, Landroid/graphics/Rect;
    invoke-direct { v1 }, Landroid/graphics/Rect;-><init>()V
  .line 189
    iget-object v2, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->clearButton:Landroid/widget/TextView;
    invoke-virtual { v2 }, Landroid/widget/TextView;->getBackground()Landroid/graphics/drawable/Drawable;
    move-result-object v2
    if-eqz v2, :L2
  .line 190
    iget-object v2, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->clearButton:Landroid/widget/TextView;
    invoke-virtual { v2 }, Landroid/widget/TextView;->getBackground()Landroid/graphics/drawable/Drawable;
    move-result-object v2
    invoke-virtual { v2, v1 }, Landroid/graphics/drawable/Drawable;->getPadding(Landroid/graphics/Rect;)Z
  :L2
  .line 192
    iget-object v2, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->clearButton:Landroid/widget/TextView;
    const/high16 v3, 0x41700000
    invoke-virtual { p0, v3 }, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->dp(F)I
    move-result v3
    iget v4, v1, Landroid/graphics/Rect;->top:I
    const/high16 v5, 0x41700000
    invoke-virtual { p0, v5 }, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->dp(F)I
    move-result v5
    iget v1, v1, Landroid/graphics/Rect;->bottom:I
    invoke-virtual { v2, v3, v4, v5, v1 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 193
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->clearButton:Landroid/widget/TextView;
    invoke-virtual { v1, v9 }, Landroid/widget/TextView;->setClickable(Z)V
  .line 194
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->clearButton:Landroid/widget/TextView;
    new-instance v2, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel$4;
    invoke-direct { v2, p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel$4;-><init>(Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;)V
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 205
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v1, v7, v7 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
  .line 206
    const/16 v2, 16
    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->gravity:I
  .line 207
    const/high16 v2, 0x40800000
    invoke-virtual { p0, v2 }, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->dp(F)I
    move-result v2
    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I
  .line 208
    invoke-virtual { p0, v10 }, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->dp(F)I
    move-result v2
    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I
  .line 209
    iget-object v2, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->clearButton:Landroid/widget/TextView;
    invoke-virtual { v0, v2, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 210
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->expandedView:Landroid/widget/LinearLayout;
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v2, v6, v7 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v1, v0, v2 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 213
    new-instance v0, Landroid/widget/FrameLayout;
    invoke-direct { v0, p1 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
  .line 214
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->expandedView:Landroid/widget/LinearLayout;
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v2, v6, v8, v10 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
    invoke-virtual { v1, v0, v2 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 215
    new-instance v1, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;
    invoke-direct { v1, p1 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;-><init>(Landroid/content/Context;)V
    iput-object v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->scroll:Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;
  .line 216
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->scroll:Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;
    invoke-virtual { v1, v8 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->setVerticalFadingEdgeEnabled(Z)V
  .line 217
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->scroll:Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;
    invoke-virtual { v1, v9 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->setOverScrollMode(I)V
  .line 218
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->scroll:Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;
    invoke-direct { v2, v6, v6 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v0, v1, v2 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 219
    new-instance v1, Landroid/widget/LinearLayout;
    invoke-direct { v1, p1 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
  .line 220
    invoke-virtual { v1, v9 }, Landroid/widget/LinearLayout;->setOrientation(I)V
  .line 221
    iget-object v2, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->scroll:Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;
    new-instance v3, Landroid/view/ViewGroup$LayoutParams;
    invoke-direct { v3, v6, v7 }, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V
    invoke-virtual { v2, v1, v3 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 222
    const-string v2, "No notifications"
    invoke-virtual { p0, v2 }, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->title(Ljava/lang/String;)Landroid/widget/TextView;
    move-result-object v2
    iput-object v2, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->noNotificationsTitle:Landroid/widget/TextView;
  .line 223
    const-string v2, "Ongoing"
    invoke-virtual { p0, v2 }, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->title(Ljava/lang/String;)Landroid/widget/TextView;
    move-result-object v2
    iput-object v2, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->ongoingTitle:Landroid/widget/TextView;
  .line 224
    const-string v2, "Notifications"
    invoke-virtual { p0, v2 }, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->title(Ljava/lang/String;)Landroid/widget/TextView;
    move-result-object v2
    iput-object v2, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->latestTitle:Landroid/widget/TextView;
  .line 225
    new-instance v2, Landroid/widget/LinearLayout;
    invoke-direct { v2, p1 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    iput-object v2, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->ongoingItems:Landroid/widget/LinearLayout;
  .line 226
    iget-object v2, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->ongoingItems:Landroid/widget/LinearLayout;
    invoke-virtual { v2, v9 }, Landroid/widget/LinearLayout;->setOrientation(I)V
  .line 227
    new-instance v2, Landroid/widget/LinearLayout;
    invoke-direct { v2, p1 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    iput-object v2, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->latestItems:Landroid/widget/LinearLayout;
  .line 228
    iget-object v2, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->latestItems:Landroid/widget/LinearLayout;
    invoke-virtual { v2, v9 }, Landroid/widget/LinearLayout;->setOrientation(I)V
  .line 229
    iget-object v2, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->noNotificationsTitle:Landroid/widget/TextView;
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v3, v6, v7 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v1, v2, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 230
    iget-object v2, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->ongoingTitle:Landroid/widget/TextView;
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v3, v6, v7 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v1, v2, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 231
    iget-object v2, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->ongoingItems:Landroid/widget/LinearLayout;
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v3, v6, v7 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v1, v2, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 232
    iget-object v2, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->latestTitle:Landroid/widget/TextView;
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v3, v6, v7 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v1, v2, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 233
    iget-object v2, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->latestItems:Landroid/widget/LinearLayout;
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v3, v6, v7 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v1, v2, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 234
    new-instance v1, Landroid/widget/ImageView;
    invoke-direct { v1, p1 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
  .line 235
    const-string v2, "title_bar_shadow"
    invoke-virtual { p0, v2 }, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->res(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    move-result-object v2
    invoke-virtual { v1, v2 }, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
  .line 236
    sget-object v2, Landroid/widget/ImageView$ScaleType;->FIT_XY:Landroid/widget/ImageView$ScaleType;
    invoke-virtual { v1, v2 }, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V
  .line 237
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;
    invoke-direct { v2, v6, v6 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v0, v1, v2 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 239
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->setAreThereNotifications()V
  .line 240
    const/4 v0, 0
    const/4 v1, 0
    invoke-virtual { p0, v8, v0, v8, v1 }, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->updateNetworkName(ZLjava/lang/String;ZLjava/lang/String;)V
  .line 241
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->slider:Landroid/widget/FrameLayout;
    iget v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->panelH:I
    neg-int v1, v1
    int-to-float v1, v1
    invoke-virtual { v0, v1 }, Landroid/widget/FrameLayout;->setTranslationY(F)V
  .line 242
    iget v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->displayH:I
    neg-int v0, v0
    iput v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->trackingPosition:I
  .line 243
    invoke-static { p0 }, Lcom/techno/technoui/settings/customfont/Fonts;->apply(Landroid/view/View;)V
  .line 244
    return-void
  :L3
  .line 159
    const/high16 v0, 0x41c00000
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->dp(F)I
    move-result v0
    goto/16 :L0
.end method

.method add(Landroid/service/notification/StatusBarNotification;)V
  .registers 12
  .prologue
    const/4 v2, 1
    const/4 v3, 0
  .line 387
    invoke-virtual { p1 }, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;
    move-result-object v0
    iget v0, v0, Landroid/app/Notification;->flags:I
    and-int/lit8 v0, v0, 2
    if-eqz v0, :L5
    move v1, v2
  :L0
  .line 388
    if-eqz v1, :L6
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->ongoing:Ljava/util/ArrayList;
    move-object v4, v0
  :L1
  .line 389
    if-eqz v1, :L7
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->ongoingItems:Landroid/widget/LinearLayout;
    move-object v1, v0
  :L2
  .line 390
    new-instance v5, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel$Entry;
    invoke-direct { v5 }, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel$Entry;-><init>()V
  .line 391
    iput-object p1, v5, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel$Entry;->sbn:Landroid/service/notification/StatusBarNotification;
  .line 392
    invoke-virtual { p0, p1, v1 }, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->makeRow(Landroid/service/notification/StatusBarNotification;Landroid/view/ViewGroup;)Landroid/view/View;
    move-result-object v0
    iput-object v0, v5, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel$Entry;->row:Landroid/view/View;
  .line 393
    iget-object v0, v5, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel$Entry;->row:Landroid/view/View;
    if-eqz v0, :L8
    move v0, v2
  :L3
    iput-boolean v0, v5, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel$Entry;->ok:Z
  .line 394
    iget-boolean v0, v5, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel$Entry;->ok:Z
    if-nez v0, :L9
  :L4
  .line 406
    return-void
  :L5
    move v1, v3
  .line 387
    goto :L0
  :L6
  .line 388
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->latest:Ljava/util/ArrayList;
    move-object v4, v0
    goto :L1
  :L7
  .line 389
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->latestItems:Landroid/widget/LinearLayout;
    move-object v1, v0
    goto :L2
  :L8
    move v0, v3
  .line 393
    goto :L3
  :L9
  .line 397
    invoke-virtual { v4 }, Ljava/util/ArrayList;->size()I
    move-result v2
  :L10
  .line 398
    invoke-virtual { v4 }, Ljava/util/ArrayList;->size()I
    move-result v0
    if-ge v3, v0, :L13
  .line 399
    invoke-virtual { v4, v3 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel$Entry;
    iget-object v0, v0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel$Entry;->sbn:Landroid/service/notification/StatusBarNotification;
    invoke-virtual { v0 }, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;
    move-result-object v0
    iget-wide v6, v0, Landroid/app/Notification;->when:J
    invoke-virtual { p1 }, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;
    move-result-object v0
    iget-wide v8, v0, Landroid/app/Notification;->when:J
    cmp-long v0, v6, v8
    if-lez v0, :L12
  :L11
  .line 404
    invoke-virtual { v4, v3, v5 }, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V
  .line 405
    iget-object v0, v5, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel$Entry;->row:Landroid/view/View;
    invoke-virtual { v1, v0, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;I)V
    goto :L4
  :L12
  .line 398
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
  .line 592
    iget-boolean v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->expandedVisible:Z
    if-nez v0, :L1
  :L0
  .line 600
    return-void
  :L1
  .line 595
    iget-boolean v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->animating:Z
    if-eqz v0, :L3
    iget v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->animY:F
    float-to-int v0, v0
  :L2
  .line 597
    iput-boolean v3, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->expanded:Z
  .line 598
    const/4 v1, 0
    invoke-virtual { p0, v0, v1 }, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->prepareTracking(IZ)V
  .line 599
    const/high16 v1, 0xc4fa0000
    iget v2, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->physScale:F
    mul-float/2addr v1, v2
    invoke-virtual { p0, v0, v1, v3 }, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->performFling(IFZ)V
    goto :L0
  :L3
  .line 595
    iget v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->displayH:I
    add-int/lit8 v0, v0, -1
    goto :L2
.end method

.method public animateExpand()V
  .registers 5
  .prologue
    const/4 v3, 1
    const/4 v2, 0
  .line 584
    iget-boolean v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->expanded:Z
    if-eqz v0, :L1
  :L0
  .line 589
    return-void
  :L1
  .line 587
    invoke-virtual { p0, v2, v3 }, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->prepareTracking(IZ)V
  .line 588
    const/high16 v0, 0x44fa0000
    iget v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->physScale:F
    mul-float/2addr v0, v1
    invoke-virtual { p0, v2, v0, v3 }, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->performFling(IFZ)V
    goto :L0
.end method

.method appLabel(Landroid/service/notification/StatusBarNotification;)Ljava/lang/CharSequence;
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L3
  .registers 6
  :L0
  .prologue
  .line 540
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-virtual { v0 }, Landroid/accessibilityservice/AccessibilityService;->getPackageManager()Landroid/content/pm/PackageManager;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->svc:Landroid/accessibilityservice/AccessibilityService;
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
  .line 542
    return-object v0
  :L3
  .line 541
    move-exception v0
  .line 542
    invoke-virtual { p1 }, Landroid/service/notification/StatusBarNotification;->getPackageName()Ljava/lang/String;
    move-result-object v0
    goto :L2
.end method

.method public attach()V
  .catch Ljava/lang/Throwable; { :L2 .. :L3 } :L4
  .registers 7
  .prologue
  .line 315
    iget-boolean v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->attached:Z
    if-eqz v0, :L1
  :L0
  .line 333
    return-void
  :L1
  .line 318
    new-instance v0, Landroid/view/WindowManager$LayoutParams;
    iget v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->panelW:I
    iget v2, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->panelH:I
    const/16 v3, 2032
    const/16 v4, 792
    const/4 v5, -3
    invoke-direct/range { v0 .. v5 }, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V
    iput-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->params:Landroid/view/WindowManager$LayoutParams;
  .line 319
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->params:Landroid/view/WindowManager$LayoutParams;
    const/16 v1, 51
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I
  .line 320
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->params:Landroid/view/WindowManager$LayoutParams;
    const/4 v1, 0
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->x:I
  .line 321
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->params:Landroid/view/WindowManager$LayoutParams;
    iget v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->statusBarH:I
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->y:I
  .line 322
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->params:Landroid/view/WindowManager$LayoutParams;
    const-string v1, "G23Panel"
    invoke-virtual { v0, v1 }, Landroid/view/WindowManager$LayoutParams;->setTitle(Ljava/lang/CharSequence;)V
  .line 323
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->wm:Landroid/view/WindowManager;
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->params:Landroid/view/WindowManager$LayoutParams;
    invoke-interface { v0, p0, v1 }, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 324
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->attached:Z
  :L2
  .line 326
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->svc:Landroid/accessibilityservice/AccessibilityService;
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->spnReceiver:Landroid/content/BroadcastReceiver;
    new-instance v2, Landroid/content/IntentFilter;
    const-string v3, "android.provider.Telephony.SPN_STRINGS_UPDATED"
    invoke-direct { v2, v3 }, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, v1, v2 }, Landroid/accessibilityservice/AccessibilityService;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
    move-result-object v0
  .line 327
    if-eqz v0, :L0
  .line 328
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->spnReceiver:Landroid/content/BroadcastReceiver;
    iget-object v2, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-virtual { v1, v2, v0 }, Landroid/content/BroadcastReceiver;->onReceive(Landroid/content/Context;Landroid/content/Intent;)V
  :L3
    goto :L0
  :L4
  .line 330
    move-exception v0
    goto :L0
.end method

.method public collapse()V
  .registers 1
  .prologue
  .line 365
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->animateCollapse()V
  .line 366
    return-void
.end method

.method computeGeometry()V
  .registers 6
  .prologue
    const/4 v1, 1
    const/4 v2, 0
  .line 255
    new-instance v3, Landroid/util/DisplayMetrics;
    invoke-direct { v3 }, Landroid/util/DisplayMetrics;-><init>()V
  .line 256
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->wm:Landroid/view/WindowManager;
    invoke-interface { v0 }, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;
    move-result-object v0
    invoke-virtual { v0, v3 }, Landroid/view/Display;->getRealMetrics(Landroid/util/DisplayMetrics;)V
  .line 257
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-virtual { v0 }, Landroid/accessibilityservice/AccessibilityService;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;
    move-result-object v0
    iget v0, v0, Landroid/content/res/Configuration;->orientation:I
    const/4 v4, 2
    if-ne v0, v4, :L2
    move v0, v1
  :L0
  .line 258
    iget-object v4, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-static { v4 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->heightPx(Landroid/content/Context;)I
    move-result v4
    iput v4, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->statusBarH:I
  .line 259
    iget-object v4, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-static { v4 }, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->isNavBarEnabled(Landroid/content/Context;)Z
    move-result v4
  .line 260
    if-eqz v4, :L4
  .line 261
    if-eqz v0, :L3
  .line 262
    iget v0, v3, Landroid/util/DisplayMetrics;->widthPixels:I
    iget-object v2, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-static { v2, v1 }, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->navBarThicknessPx(Landroid/content/Context;Z)I
    move-result v1
    sub-int/2addr v0, v1
    iput v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->panelW:I
  .line 263
    iget v0, v3, Landroid/util/DisplayMetrics;->heightPixels:I
    iget v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->statusBarH:I
    sub-int/2addr v0, v1
    iput v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->panelH:I
  :L1
  .line 272
    iget v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->statusBarH:I
    iget v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->panelH:I
    add-int/2addr v0, v1
    iput v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->displayH:I
  .line 273
    const/high16 v0, 0x40a00000
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->dp(F)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->edgeBorder:I
  .line 274
    return-void
  :L2
    move v0, v2
  .line 257
    goto :L0
  :L3
  .line 265
    iget v0, v3, Landroid/util/DisplayMetrics;->widthPixels:I
    iput v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->panelW:I
  .line 266
    iget v0, v3, Landroid/util/DisplayMetrics;->heightPixels:I
    iget v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->statusBarH:I
    sub-int/2addr v0, v1
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-static { v1, v2 }, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->navBarThicknessPx(Landroid/content/Context;Z)I
    move-result v1
    sub-int/2addr v0, v1
    iput v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->panelH:I
    goto :L1
  :L4
  .line 269
    iget v0, v3, Landroid/util/DisplayMetrics;->widthPixels:I
    iput v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->panelW:I
  .line 270
    iget v0, v3, Landroid/util/DisplayMetrics;->heightPixels:I
    iget v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->statusBarH:I
    sub-int/2addr v0, v1
    iput v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->panelH:I
    goto :L1
.end method

.method defaultContent(Landroid/service/notification/StatusBarNotification;)Landroid/view/View;
  .registers 12
  .prologue
  .line 482
    invoke-virtual { p1 }, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;
    move-result-object v2
  .line 483
    iget-object v0, v2, Landroid/app/Notification;->extras:Landroid/os/Bundle;
    const-string v1, "android.title"
    invoke-virtual { v0, v1 }, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;)Ljava/lang/CharSequence;
    move-result-object v1
  .line 484
    iget-object v0, v2, Landroid/app/Notification;->extras:Landroid/os/Bundle;
    const-string v3, "android.text"
    invoke-virtual { v0, v3 }, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;)Ljava/lang/CharSequence;
    move-result-object v3
  .line 485
    new-instance v4, Landroid/widget/LinearLayout;
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-direct { v4, v0 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
  .line 486
    const/4 v0, 1
    invoke-virtual { v4, v0 }, Landroid/widget/LinearLayout;->setOrientation(I)V
  .line 487
    const/high16 v0, 0x40a00000
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->dp(F)I
    move-result v0
    const/high16 v5, 0x40e00000
    invoke-virtual { p0, v5 }, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->dp(F)I
    move-result v5
    const/4 v6, 0
    const/4 v7, 0
    invoke-virtual { v4, v0, v5, v6, v7 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 488
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;
    const/4 v5, -1
    const/4 v6, -1
    invoke-direct { v0, v5, v6 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v4, v0 }, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  .line 490
    new-instance v5, Landroid/widget/LinearLayout;
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-direct { v5, v0 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
  .line 491
    const/4 v0, 0
    const/high16 v6, 0x40400000
    invoke-virtual { p0, v6 }, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->dp(F)I
    move-result v6
    const/4 v7, 0
    const/4 v8, 0
    invoke-virtual { v5, v0, v6, v7, v8 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 492
    new-instance v6, Landroid/widget/ImageView;
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-direct { v6, v0 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
  .line 493
    sget-object v0, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;
    invoke-virtual { v6, v0 }, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V
  .line 494
    invoke-virtual { p0, p1 }, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->smallIcon(Landroid/service/notification/StatusBarNotification;)Landroid/graphics/drawable/Drawable;
    move-result-object v0
  .line 495
    if-nez v0, :L0
  .line 496
    const-string v0, "arrow_down_float"
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->res(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    move-result-object v0
  :L0
  .line 498
    invoke-virtual { v6, v0 }, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
  .line 499
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;
    const/high16 v7, 0x41c80000
    invoke-virtual { p0, v7 }, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->dp(F)I
    move-result v7
    const/high16 v8, 0x41c80000
    invoke-virtual { p0, v8 }, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->dp(F)I
    move-result v8
    invoke-direct { v0, v7, v8 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v5, v6, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 500
    const/high16 v0, 0x41800000
    const/high16 v6, 0xff000000
    const/4 v7, 1
    invoke-virtual { p0, v0, v6, v7 }, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->text(FIZ)Landroid/widget/TextView;
    move-result-object v6
  .line 501
    const/4 v0, 1
    invoke-virtual { v6, v0 }, Landroid/widget/TextView;->setSingleLine(Z)V
  .line 502
    sget-object v0, Landroid/text/TextUtils$TruncateAt;->MARQUEE:Landroid/text/TextUtils$TruncateAt;
    invoke-virtual { v6, v0 }, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V
  .line 503
    const/4 v0, 1
    invoke-virtual { v6, v0 }, Landroid/widget/TextView;->setHorizontalFadingEdgeEnabled(Z)V
  .line 504
    const/high16 v0, 0x40800000
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->dp(F)I
    move-result v0
    const/4 v7, 0
    const/4 v8, 0
    const/4 v9, 0
    invoke-virtual { v6, v0, v7, v8, v9 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 505
    if-eqz v1, :L3
    move-object v0, v1
  :L1
    invoke-virtual { v6, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 506
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v1, -1
    const/4 v7, -2
    const/high16 v8, 0x3f800000
    invoke-direct { v0, v1, v7, v8 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
    invoke-virtual { v5, v6, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 507
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v1, -1
    const/4 v6, -2
    invoke-direct { v0, v1, v6 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v4, v5, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 509
    new-instance v0, Landroid/widget/LinearLayout;
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-direct { v0, v1 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
  .line 510
    const/high16 v1, 0x41600000
    const v5, -9737365
    const/4 v6, 0
    invoke-virtual { p0, v1, v5, v6 }, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->text(FIZ)Landroid/widget/TextView;
    move-result-object v1
  .line 511
    const/4 v5, 1
    invoke-virtual { v1, v5 }, Landroid/widget/TextView;->setSingleLine(Z)V
  .line 512
    sget-object v5, Landroid/text/TextUtils$TruncateAt;->MARQUEE:Landroid/text/TextUtils$TruncateAt;
    invoke-virtual { v1, v5 }, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V
  .line 513
    const/4 v5, 1
    invoke-virtual { v1, v5 }, Landroid/widget/TextView;->setHorizontalFadingEdgeEnabled(Z)V
  .line 514
    const/high16 v5, 0x40800000
    invoke-virtual { p0, v5 }, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->dp(F)I
    move-result v5
    const/4 v6, 0
    const/4 v7, 0
    const/4 v8, 0
    invoke-virtual { v1, v5, v6, v7, v8 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 515
    invoke-virtual { v1, v3 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 516
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v5, -2
    const/4 v6, -2
    const/high16 v7, 0x3f800000
    invoke-direct { v3, v5, v6, v7 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
    invoke-virtual { v0, v1, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 517
    iget-wide v6, v2, Landroid/app/Notification;->when:J
    const-wide/16 v8, 0
    cmp-long v1, v6, v8
    if-eqz v1, :L2
  .line 518
    const/high16 v1, 0x41600000
    const v3, -9737365
    const/4 v5, 0
    invoke-virtual { p0, v1, v3, v5 }, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->text(FIZ)Landroid/widget/TextView;
    move-result-object v1
  .line 519
    const/4 v3, 1
    invoke-virtual { v1, v3 }, Landroid/widget/TextView;->setSingleLine(Z)V
  .line 520
    const/4 v3, 0
    const/4 v5, 0
    const/high16 v6, 0x40a00000
    invoke-virtual { p0, v6 }, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->dp(F)I
    move-result v6
    const/4 v7, 0
    invoke-virtual { v1, v3, v5, v6, v7 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 521
    iget-wide v2, v2, Landroid/app/Notification;->when:J
    invoke-virtual { p0, v2, v3 }, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->timeText(J)Ljava/lang/CharSequence;
    move-result-object v2
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 522
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v3, -2
    const/4 v5, -2
    invoke-direct { v2, v3, v5 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
  .line 523
    const/high16 v3, 0x40800000
    invoke-virtual { p0, v3 }, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->dp(F)I
    move-result v3
    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I
  .line 524
    invoke-virtual { v0, v1, v2 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  :L2
  .line 526
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v2, -1
    const/4 v3, -2
    invoke-direct { v1, v2, v3 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v4, v0, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 527
    return-object v4
  :L3
  .line 505
    invoke-virtual { p0, p1 }, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->appLabel(Landroid/service/notification/StatusBarNotification;)Ljava/lang/CharSequence;
    move-result-object v0
    goto/16 :L1
.end method

.method public detach()V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L6
  .catch Ljava/lang/Throwable; { :L2 .. :L3 } :L5
  .registers 3
  .prologue
  .line 336
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->handler:Landroid/os/Handler;
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->animateRunnable:Ljava/lang/Runnable;
    invoke-virtual { v0, v1 }, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V
  .line 337
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->handler:Landroid/os/Handler;
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->revealRunnable:Ljava/lang/Runnable;
    invoke-virtual { v0, v1 }, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V
  :L0
  .line 339
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->svc:Landroid/accessibilityservice/AccessibilityService;
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->spnReceiver:Landroid/content/BroadcastReceiver;
    invoke-virtual { v0, v1 }, Landroid/accessibilityservice/AccessibilityService;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
  :L1
  .line 343
    iget-boolean v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->attached:Z
    if-eqz v0, :L4
  :L2
  .line 345
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->wm:Landroid/view/WindowManager;
    invoke-interface { v0, p0 }, Landroid/view/WindowManager;->removeViewImmediate(Landroid/view/View;)V
  :L3
  .line 349
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->attached:Z
  :L4
  .line 351
    return-void
  :L5
  .line 346
    move-exception v0
    goto :L3
  :L6
  .line 340
    move-exception v0
    goto :L1
.end method

.method doAnimation()V
  .registers 5
  .prologue
    const/4 v2, 0
  .line 632
    iget-boolean v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->animating:Z
    if-eqz v0, :L0
  .line 633
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->incrementAnim()V
  .line 634
    iget v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->animY:F
    iget v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->displayH:I
    add-int/lit8 v1, v1, -1
    int-to-float v1, v1
    cmpl-float v0, v0, v1
    if-ltz v0, :L1
  .line 635
    iput-boolean v2, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->animating:Z
  .line 636
    const/16 v0, -10001
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->updateExpandedViewPos(I)V
  .line 637
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->performExpand()V
  :L0
  .line 648
    return-void
  :L1
  .line 638
    iget v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->animY:F
    iget v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->statusBarH:I
    int-to-float v1, v1
    cmpg-float v0, v0, v1
    if-gez v0, :L2
  .line 639
    iput-boolean v2, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->animating:Z
  .line 640
    invoke-virtual { p0, v2 }, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->updateExpandedViewPos(I)V
  .line 641
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->performCollapse()V
    goto :L0
  :L2
  .line 643
    iget v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->animY:F
    float-to-int v0, v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->updateExpandedViewPos(I)V
  .line 644
    iget-wide v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->curAnimationTime:J
    const-wide/16 v2, 16
    add-long/2addr v0, v2
    iput-wide v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->curAnimationTime:J
  .line 645
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->handler:Landroid/os/Handler;
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->animateRunnable:Ljava/lang/Runnable;
    iget-wide v2, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->curAnimationTime:J
    invoke-virtual { v0, v1, v2, v3 }, Landroid/os/Handler;->postAtTime(Ljava/lang/Runnable;J)Z
    goto :L0
.end method

.method doRevealAnimation()V
  .registers 5
  .prologue
  .line 670
    iget v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->closeH:I
    iget v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->statusBarH:I
    add-int/2addr v0, v1
  .line 671
    iget-boolean v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->animatingReveal:Z
    if-eqz v1, :L0
    iget-boolean v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->animating:Z
    if-eqz v1, :L0
    iget v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->animY:F
    int-to-float v2, v0
    cmpg-float v1, v1, v2
    if-gez v1, :L0
  .line 672
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->incrementAnim()V
  .line 673
    iget v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->animY:F
    int-to-float v2, v0
    cmpl-float v1, v1, v2
    if-ltz v1, :L1
  .line 674
    int-to-float v0, v0
    iput v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->animY:F
  .line 675
    iget v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->animY:F
    float-to-int v0, v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->updateExpandedViewPos(I)V
  :L0
  .line 682
    return-void
  :L1
  .line 677
    iget v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->animY:F
    float-to-int v0, v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->updateExpandedViewPos(I)V
  .line 678
    iget-wide v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->curAnimationTime:J
    const-wide/16 v2, 16
    add-long/2addr v0, v2
    iput-wide v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->curAnimationTime:J
  .line 679
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->handler:Landroid/os/Handler;
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->revealRunnable:Ljava/lang/Runnable;
    iget-wide v2, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->curAnimationTime:J
    invoke-virtual { v0, v1, v2, v3 }, Landroid/os/Handler;->postAtTime(Ljava/lang/Runnable;J)Z
    goto :L0
.end method

.method dp(F)I
  .registers 3
  .prologue
  .line 102
    iget v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->density:F
    mul-float/2addr v0, p1
    invoke-static { v0 }, Ljava/lang/Math;->round(F)I
    move-result v0
    return v0
.end method

.method public expand()V
  .registers 2
  .prologue
  .line 358
    invoke-static { }, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->isShowing()Z
    move-result v0
    if-eqz v0, :L1
  :L0
  .line 362
    return-void
  :L1
  .line 361
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->animateExpand()V
    goto :L0
.end method

.method incrementAnim()V
  .registers 8
  .prologue
  .line 659
    invoke-static { }, Landroid/os/SystemClock;->uptimeMillis()J
    move-result-wide v0
  .line 660
    iget-wide v2, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->animLastTime:J
    sub-long v2, v0, v2
    long-to-float v2, v2
    const/high16 v3, 0x447a0000
    div-float/2addr v2, v3
  .line 661
    iget v3, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->animY:F
  .line 662
    iget v4, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->animVel:F
  .line 663
    iget v5, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->animAccel:F
  .line 664
    mul-float v6, v4, v2
    add-float/2addr v3, v6
    const/high16 v6, 0x3f000000
    mul-float/2addr v6, v5
    mul-float/2addr v6, v2
    mul-float/2addr v6, v2
    add-float/2addr v3, v6
    iput v3, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->animY:F
  .line 665
    mul-float/2addr v2, v5
    add-float/2addr v2, v4
    iput v2, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->animVel:F
  .line 666
    iput-wide v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->animLastTime:J
  .line 667
    return-void
.end method

.method public interceptTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 8
  .prologue
    const/4 v5, 0
    const/4 v0, 1
    const/4 v1, 0
  .line 756
    invoke-static { }, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->isShowing()Z
    move-result v2
    if-eqz v2, :L1
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->isOpen()Z
    move-result v2
    if-nez v2, :L1
  :L0
  .line 813
    return v1
  :L1
  .line 759
    invoke-static { p0, p1 }, Lcom/techno/technoui/themes/common/notification/TapOpen;->intercept(Ljava/lang/Object;Landroid/view/MotionEvent;)Z
    move-result v2
    if-eqz v2, :L2
    move v1, v0
  .line 760
    goto :L0
  :L2
  .line 762
    invoke-static { p1 }, Lcom/techno/technoui/themes/common/notification/FastSwipe;->track(Landroid/view/MotionEvent;)V
  .line 763
    iget v2, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->statusBarH:I
  .line 764
    mul-int/lit8 v3, v2, 2
  .line 765
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getAction()I
    move-result v4
  .line 766
    if-nez v4, :L9
  .line 767
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getRawY()F
    move-result v4
    float-to-int v4, v4
  .line 768
    iget-boolean v5, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->expanded:Z
    if-nez v5, :L7
  .line 769
    sub-int/2addr v2, v4
    iput v2, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->viewDelta:I
  :L3
  .line 774
    iget-boolean v2, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->expanded:Z
    if-nez v2, :L4
    if-lt v4, v3, :L5
  :L4
    iget-boolean v2, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->expanded:Z
    if-eqz v2, :L0
    iget v2, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->displayH:I
    sub-int/2addr v2, v3
    if-le v4, v2, :L0
  :L5
  .line 776
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getRawX()F
    move-result v2
    float-to-int v2, v2
  .line 777
    iget v3, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->edgeBorder:I
    if-lt v2, v3, :L0
    iget v3, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->panelW:I
    iget v5, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->edgeBorder:I
    sub-int/2addr v3, v5
    if-ge v2, v3, :L0
  .line 778
    iget-boolean v2, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->expanded:Z
    if-nez v2, :L8
  :L6
    invoke-virtual { p0, v4, v0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->prepareTracking(IZ)V
  .line 779
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->velocityTracker:Landroid/view/VelocityTracker;
    invoke-virtual { v0, p1 }, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V
    goto :L0
  :L7
  .line 772
    iget v2, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->trackingPosition:I
    iget v5, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->panelH:I
    add-int/2addr v2, v5
    sub-int/2addr v2, v4
    iput v2, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->viewDelta:I
    goto :L3
  :L8
    move v0, v1
  .line 778
    goto :L6
  :L9
  .line 782
    iget-boolean v3, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->tracking:Z
    if-eqz v3, :L0
  .line 783
    iget-object v3, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->velocityTracker:Landroid/view/VelocityTracker;
    invoke-virtual { v3, p1 }, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V
  .line 784
    iget v3, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->closeH:I
    add-int/2addr v2, v3
  .line 785
    const/4 v3, 2
    if-ne v4, v3, :L11
  .line 786
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getRawY()F
    move-result v0
    float-to-int v0, v0
  .line 787
    iget-boolean v3, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->animatingReveal:Z
    if-eqz v3, :L10
    if-lt v0, v2, :L0
  :L10
  .line 790
    iput-boolean v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->animatingReveal:Z
  .line 791
    iget v2, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->viewDelta:I
    add-int/2addr v0, v2
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->updateExpandedViewPos(I)V
    goto :L0
  :L11
  .line 793
    if-eq v4, v0, :L12
    const/4 v2, 3
    if-ne v4, v2, :L0
  :L12
  .line 794
    iget-object v2, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->velocityTracker:Landroid/view/VelocityTracker;
    const/16 v3, 1000
    invoke-virtual { v2, v3 }, Landroid/view/VelocityTracker;->computeCurrentVelocity(I)V
  .line 795
    iget-object v2, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->velocityTracker:Landroid/view/VelocityTracker;
    invoke-virtual { v2 }, Landroid/view/VelocityTracker;->getYVelocity()F
    move-result v4
  .line 796
    cmpg-float v2, v4, v5
    if-gez v2, :L17
  :L13
  .line 797
    iget-object v2, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->velocityTracker:Landroid/view/VelocityTracker;
    invoke-virtual { v2 }, Landroid/view/VelocityTracker;->getXVelocity()F
    move-result v2
  .line 798
    cmpg-float v3, v2, v5
    if-gez v3, :L14
  .line 799
    neg-float v2, v2
  :L14
  .line 801
    const/high16 v3, 0x43160000
    iget v5, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->physScale:F
    mul-float/2addr v3, v5
  .line 802
    cmpl-float v5, v2, v3
    if-lez v5, :L15
    move v2, v3
  :L15
  .line 805
    float-to-double v4, v4
    float-to-double v2, v2
    invoke-static { v4, v5, v2, v3 }, Ljava/lang/Math;->hypot(DD)D
    move-result-wide v2
    double-to-float v2, v2
  .line 806
    if-eqz v0, :L18
  .line 807
    neg-float v0, v2
  :L16
  .line 809
    invoke-static { p1, v0 }, Lcom/techno/technoui/themes/common/notification/FastSwipe;->adjust(Landroid/view/MotionEvent;F)F
    move-result v0
  .line 810
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getRawY()F
    move-result v2
    float-to-int v2, v2
    invoke-virtual { p0, v2, v0, v1 }, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->performFling(IFZ)V
    goto/16 :L0
  :L17
    move v0, v1
  .line 796
    goto :L13
  :L18
    move v0, v2
    goto :L16
.end method

.method public isOpen()Z
  .registers 2
  .prologue
  .line 354
    iget-boolean v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->expandedVisible:Z
    return v0
.end method

.method makeExpandedVisible()V
  .catch Ljava/lang/Throwable; { :L2 .. :L3 } :L4
  .registers 4
  .prologue
    const/4 v2, 1
  .line 568
    iget-boolean v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->expandedVisible:Z
    if-eqz v0, :L1
  :L0
  .line 581
    return-void
  :L1
  .line 571
    iput-boolean v2, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->expandedVisible:Z
  .line 572
    const/16 v0, -10000
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->updateExpandedViewPos(I)V
  .line 573
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->params:Landroid/view/WindowManager$LayoutParams;
    iget v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I
    and-int/lit8 v1, v1, -17
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I
  :L2
  .line 575
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->wm:Landroid/view/WindowManager;
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->params:Landroid/view/WindowManager$LayoutParams;
    invoke-interface { v0, p0, v1 }, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  :L3
  .line 579
    const/4 v0, 0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->setVisibility(I)V
  .line 580
    invoke-static { v2 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->panelVisible(Z)V
    goto :L0
  :L4
  .line 576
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
  .line 425
    new-instance v1, Landroid/widget/LinearLayout;
    iget-object v2, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-direct { v1, v2 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
  .line 426
    invoke-virtual { v1, v6 }, Landroid/widget/LinearLayout;->setOrientation(I)V
  .line 427
    new-instance v2, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel$6;
    iget-object v3, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-direct { v2, p0, v3 }, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel$6;-><init>(Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;Landroid/content/Context;)V
  .line 433
    const-string v3, "status_bar_item_background"
    invoke-virtual { p0, v3 }, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->res(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    move-result-object v3
    invoke-virtual { v2, v3 }, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V
  .line 434
    invoke-virtual { v2, v6 }, Landroid/widget/FrameLayout;->setFocusable(Z)V
  .line 435
    invoke-virtual { v2, v6 }, Landroid/widget/FrameLayout;->setClickable(Z)V
  .line 436
    const/high16 v3, 0x40c00000
    invoke-virtual { p0, v3 }, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->sp(F)I
    move-result v3
    invoke-virtual { v2, v4, v4, v3, v4 }, Landroid/widget/FrameLayout;->setPadding(IIII)V
  .line 437
    const/high16 v3, 0x60000
    invoke-virtual { v2, v3 }, Landroid/widget/FrameLayout;->setDescendantFocusability(I)V
  .line 438
    invoke-virtual { p1 }, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;
    move-result-object v3
    iget-object v3, v3, Landroid/app/Notification;->contentIntent:Landroid/app/PendingIntent;
  .line 439
    new-instance v4, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel$7;
    invoke-direct { v4, p0, v3, p1 }, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel$7;-><init>(Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;Landroid/app/PendingIntent;Landroid/service/notification/StatusBarNotification;)V
    invoke-virtual { v2, v4 }, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 460
    invoke-virtual { p1 }, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;
    move-result-object v3
    iget-object v3, v3, Landroid/app/Notification;->contentView:Landroid/widget/RemoteViews;
  .line 461
    if-eqz v3, :L2
  :L0
  .line 463
    iget-object v4, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-virtual { v3, v4, v2 }, Landroid/widget/RemoteViews;->apply(Landroid/content/Context;Landroid/view/ViewGroup;)Landroid/view/View;
  :L1
    move-result-object v0
  :L2
  .line 468
    if-nez v0, :L3
  .line 469
    invoke-virtual { p0, p1 }, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->defaultContent(Landroid/service/notification/StatusBarNotification;)Landroid/view/View;
    move-result-object v0
  :L3
  .line 471
    invoke-virtual { v2, v0 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V
  .line 472
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;
    const/high16 v3, 0x42800000
    invoke-virtual { p0, v3 }, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->sp(F)I
    move-result v3
    invoke-direct { v0, v5, v3 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v1, v2, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 473
    new-instance v0, Landroid/view/View;
    iget-object v2, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-direct { v0, v2 }, Landroid/view/View;-><init>(Landroid/content/Context;)V
  .line 474
    const-string v2, "divider_horizontal_light_opaque"
    invoke-virtual { p0, v2 }, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->res(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    move-result-object v2
    invoke-virtual { v0, v2 }, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V
  .line 475
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v3, -2
    invoke-direct { v2, v5, v3 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v1, v0, v2 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 476
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;
    const/high16 v2, 0x42820000
    invoke-virtual { p0, v2 }, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->sp(F)I
    move-result v2
    invoke-direct { v0, v5, v2 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v1, v0 }, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  .line 477
    return-object v1
  :L4
  .line 464
    move-exception v3
    goto :L2
.end method

.method performCollapse()V
  .catch Ljava/lang/Throwable; { :L2 .. :L3 } :L4
  .registers 4
  .prologue
    const/4 v2, 0
  .line 612
    iget-boolean v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->expandedVisible:Z
    if-nez v0, :L1
  :L0
  .line 629
    return-void
  :L1
  .line 615
    iput-boolean v2, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->expandedVisible:Z
  .line 616
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->params:Landroid/view/WindowManager$LayoutParams;
    iget v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I
    or-int/lit8 v1, v1, 16
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I
  :L2
  .line 618
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->wm:Landroid/view/WindowManager;
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->params:Landroid/view/WindowManager$LayoutParams;
    invoke-interface { v0, p0, v1 }, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  :L3
  .line 622
    const/16 v0, 8
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->setVisibility(I)V
  .line 623
    invoke-static { v2 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->panelVisible(Z)V
  .line 624
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->scroll:Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;
    invoke-virtual { v0, v2, v2 }, Lcom/techno/technoui/themes/gingerbread/notification/G23ScrollView;->scrollTo(II)V
  .line 625
    iget-boolean v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->expanded:Z
    if-eqz v0, :L0
  .line 628
    iput-boolean v2, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->expanded:Z
    goto :L0
  :L4
  .line 619
    move-exception v0
    goto :L3
.end method

.method performExpand()V
  .registers 2
  .prologue
  .line 603
    iget-boolean v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->expanded:Z
    if-eqz v0, :L1
  :L0
  .line 609
    return-void
  :L1
  .line 606
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->expanded:Z
  .line 607
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->makeExpandedVisible()V
  .line 608
    const/16 v0, -10001
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->updateExpandedViewPos(I)V
    goto :L0
.end method

.method performFling(IFZ)V
  .registers 11
  .prologue
    const/high16 v6, 0x44fa0000
    const/high16 v5, 0xc4fa0000
    const/4 v4, 0
  .line 713
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->animatingReveal:Z
  .line 714
    iget v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->displayH:I
    int-to-float v0, v0
    iput v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->displayHeight:F
  .line 715
    int-to-float v0, p1
    iput v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->animY:F
  .line 716
    iput p2, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->animVel:F
  .line 717
    const/high16 v0, 0x43480000
    iget v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->physScale:F
    mul-float/2addr v0, v1
  .line 718
    iget-boolean v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->expanded:Z
    if-eqz v1, :L3
  .line 719
    if-nez p3, :L2
    cmpl-float v1, p2, v0
    if-gtz v1, :L0
    int-to-float v1, p1
    iget v2, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->displayHeight:F
    const/high16 v3, 0x41c80000
    sub-float/2addr v2, v3
    cmpl-float v1, v1, v2
    if-lez v1, :L2
    neg-float v0, v0
    cmpl-float v0, p2, v0
    if-lez v0, :L2
  :L0
  .line 721
    iget v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->physScale:F
    mul-float/2addr v0, v6
    iput v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->animAccel:F
  .line 722
    cmpg-float v0, p2, v4
    if-gez v0, :L1
  .line 723
    iput v4, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->animVel:F
  :L1
  .line 744
    invoke-static { }, Landroid/os/SystemClock;->uptimeMillis()J
    move-result-wide v0
  .line 745
    iput-wide v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->animLastTime:J
  .line 746
    const-wide/16 v2, 16
    add-long/2addr v0, v2
    iput-wide v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->curAnimationTime:J
  .line 747
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->animating:Z
  .line 748
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->handler:Landroid/os/Handler;
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->animateRunnable:Ljava/lang/Runnable;
    invoke-virtual { v0, v1 }, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V
  .line 749
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->handler:Landroid/os/Handler;
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->revealRunnable:Ljava/lang/Runnable;
    invoke-virtual { v0, v1 }, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V
  .line 750
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->handler:Landroid/os/Handler;
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->animateRunnable:Ljava/lang/Runnable;
    iget-wide v2, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->curAnimationTime:J
    invoke-virtual { v0, v1, v2, v3 }, Landroid/os/Handler;->postAtTime(Ljava/lang/Runnable;J)Z
  .line 751
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->stopTracking()V
  .line 752
    return-void
  :L2
  .line 726
    iget v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->physScale:F
    mul-float/2addr v0, v5
    iput v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->animAccel:F
  .line 727
    cmpl-float v0, p2, v4
    if-lez v0, :L1
  .line 728
    iput v4, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->animVel:F
    goto :L1
  :L3
  .line 732
    if-nez p3, :L4
    cmpl-float v1, p2, v0
    if-gtz v1, :L4
    int-to-float v1, p1
    iget v2, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->displayHeight:F
    const/high16 v3, 0x40000000
    div-float/2addr v2, v3
    cmpl-float v1, v1, v2
    if-lez v1, :L5
    neg-float v0, v0
    cmpl-float v0, p2, v0
    if-lez v0, :L5
  :L4
  .line 733
    iget v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->physScale:F
    mul-float/2addr v0, v6
    iput v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->animAccel:F
  .line 734
    cmpg-float v0, p2, v4
    if-gez v0, :L1
  .line 735
    iput v4, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->animVel:F
    goto :L1
  :L5
  .line 738
    iget v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->physScale:F
    mul-float/2addr v0, v5
    iput v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->animAccel:F
  .line 739
    cmpl-float v0, p2, v4
    if-lez v0, :L1
  .line 740
    iput v4, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->animVel:F
    goto :L1
.end method

.method prepareTracking(IZ)V
  .registers 8
  .prologue
    const/4 v4, 1
  .line 685
    iput-boolean v4, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->tracking:Z
  .line 686
    invoke-static { }, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->velocityTracker:Landroid/view/VelocityTracker;
  .line 687
    if-eqz p2, :L1
  .line 688
    const/high16 v0, 0x44fa0000
    iget v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->physScale:F
    mul-float/2addr v0, v1
    iput v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->animAccel:F
  .line 689
    const/high16 v0, 0x43480000
    iget v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->physScale:F
    mul-float/2addr v0, v1
    iput v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->animVel:F
  .line 690
    iget v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->statusBarH:I
    int-to-float v0, v0
    iput v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->animY:F
  .line 691
    iget v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->animY:F
    float-to-int v0, v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->updateExpandedViewPos(I)V
  .line 692
    iput-boolean v4, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->animating:Z
  .line 693
    iput-boolean v4, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->animatingReveal:Z
  .line 694
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->handler:Landroid/os/Handler;
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->animateRunnable:Ljava/lang/Runnable;
    invoke-virtual { v0, v1 }, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V
  .line 695
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->handler:Landroid/os/Handler;
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->revealRunnable:Ljava/lang/Runnable;
    invoke-virtual { v0, v1 }, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V
  .line 696
    invoke-static { }, Landroid/os/SystemClock;->uptimeMillis()J
    move-result-wide v0
  .line 697
    iput-wide v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->animLastTime:J
  .line 698
    const-wide/16 v2, 16
    add-long/2addr v0, v2
    iput-wide v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->curAnimationTime:J
  .line 699
    iput-boolean v4, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->animating:Z
  .line 700
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->handler:Landroid/os/Handler;
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->revealRunnable:Ljava/lang/Runnable;
    iget-wide v2, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->curAnimationTime:J
    invoke-virtual { v0, v1, v2, v3 }, Landroid/os/Handler;->postAtTime(Ljava/lang/Runnable;J)Z
  .line 701
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->makeExpandedVisible()V
  :L0
  .line 710
    return-void
  :L1
  .line 704
    iget-boolean v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->animating:Z
    if-eqz v0, :L2
  .line 705
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->animating:Z
  .line 706
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->handler:Landroid/os/Handler;
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->animateRunnable:Ljava/lang/Runnable;
    invoke-virtual { v0, v1 }, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V
  :L2
  .line 708
    iget v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->viewDelta:I
    add-int/2addr v0, p1
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->updateExpandedViewPos(I)V
    goto :L0
.end method

.method res(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
  .catch Ljava/lang/Throwable; { :L0 .. :L3 } :L4
  .registers 7
  .prologue
    const/4 v0, 0
  :L0
  .line 111
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-virtual { v1 }, Landroid/accessibilityservice/AccessibilityService;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v3, "g23_"
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    const-string v3, "drawable"
    iget-object v4, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->svc:Landroid/accessibilityservice/AccessibilityService;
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
    iget-object v2, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->svc:Landroid/accessibilityservice/AccessibilityService;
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
  .line 409
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->ongoing:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->isEmpty()Z
    move-result v0
    if-nez v0, :L4
    move v1, v2
  :L0
  .line 410
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->latest:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->isEmpty()Z
    move-result v0
    if-nez v0, :L5
    move v4, v2
  :L1
  .line 412
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->latest:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v7
    move v5, v3
  :L2
    invoke-interface { v7 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L6
    invoke-interface { v7 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel$Entry;
  .line 413
    iget-object v0, v0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel$Entry;->sbn:Landroid/service/notification/StatusBarNotification;
    invoke-virtual { v0 }, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;
    move-result-object v0
    iget v0, v0, Landroid/app/Notification;->flags:I
    and-int/lit8 v0, v0, 32
    if-nez v0, :L15
    move v0, v2
  :L3
    move v5, v0
  .line 416
    goto :L2
  :L4
    move v1, v3
  .line 409
    goto :L0
  :L5
    move v4, v3
  .line 410
    goto :L1
  :L6
  .line 417
    iget-object v2, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->clearButton:Landroid/widget/TextView;
    if-eqz v5, :L12
    move v0, v3
  :L7
    invoke-virtual { v2, v0 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 418
    iget-object v2, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->ongoingTitle:Landroid/widget/TextView;
    if-eqz v1, :L13
    move v0, v3
  :L8
    invoke-virtual { v2, v0 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 419
    iget-object v2, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->latestTitle:Landroid/widget/TextView;
    if-eqz v4, :L14
    move v0, v3
  :L9
    invoke-virtual { v2, v0 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 420
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->noNotificationsTitle:Landroid/widget/TextView;
    if-nez v1, :L10
    if-eqz v4, :L11
  :L10
    move v3, v6
  :L11
    invoke-virtual { v0, v3 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 421
    return-void
  :L12
  .line 417
    const/4 v0, 4
    goto :L7
  :L13
    move v0, v6
  .line 418
    goto :L8
  :L14
    move v0, v6
  .line 419
    goto :L9
  :L15
    move v0, v5
    goto :L3
.end method

.method public setNotifications([Landroid/service/notification/StatusBarNotification;)V
  .registers 5
  .prologue
  .line 370
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->ongoingItems:Landroid/widget/LinearLayout;
    invoke-virtual { v0 }, Landroid/widget/LinearLayout;->removeAllViews()V
  .line 371
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->latestItems:Landroid/widget/LinearLayout;
    invoke-virtual { v0 }, Landroid/widget/LinearLayout;->removeAllViews()V
  .line 372
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->ongoing:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->clear()V
  .line 373
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->latest:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->clear()V
  .line 374
    if-eqz p1, :L2
  .line 375
    array-length v1, p1
    const/4 v0, 0
  :L0
    if-ge v0, v1, :L2
    aget-object v2, p1, v0
  .line 376
    if-eqz v2, :L1
  .line 377
    invoke-virtual { p0, v2 }, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->add(Landroid/service/notification/StatusBarNotification;)V
  :L1
  .line 375
    add-int/lit8 v0, v0, 1
    goto :L0
  :L2
  .line 381
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->setAreThereNotifications()V
  .line 382
    invoke-static { p0 }, Lcom/techno/technoui/settings/customfont/Fonts;->apply(Landroid/view/View;)V
  .line 383
    return-void
.end method

.method smallIcon(Landroid/service/notification/StatusBarNotification;)Landroid/graphics/drawable/Drawable;
  .catch Ljava/lang/Throwable; { :L0 .. :L4 } :L5
  .registers 7
  .prologue
    const/4 v1, 0
  :L0
  .line 549
    invoke-virtual { p1 }, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/app/Notification;->getSmallIcon()Landroid/graphics/drawable/Icon;
    move-result-object v0
  .line 550
    if-nez v0, :L2
    move-object v0, v1
  :L1
  .line 562
    return-object v0
  :L2
  .line 553
    iget-object v2, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-virtual { p1 }, Landroid/service/notification/StatusBarNotification;->getPackageName()Ljava/lang/String;
    move-result-object v3
    const/4 v4, 2
    invoke-virtual { v2, v3, v4 }, Landroid/accessibilityservice/AccessibilityService;->createPackageContext(Ljava/lang/String;I)Landroid/content/Context;
    move-result-object v2
  .line 554
    invoke-virtual { v0, v2 }, Landroid/graphics/drawable/Icon;->loadDrawable(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;
    move-result-object v0
  .line 555
    if-eqz v0, :L1
  .line 556
    invoke-virtual { p1 }, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;
    move-result-object v2
    iget v2, v2, Landroid/app/Notification;->color:I
  .line 557
    invoke-virtual { v0 }, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;
    move-result-object v0
  .line 558
    if-eqz v2, :L6
  :L3
    sget-object v3, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;
    invoke-virtual { v0, v2, v3 }, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V
  :L4
    goto :L1
  :L5
  .line 561
    move-exception v0
    move-object v0, v1
  .line 562
    goto :L1
  :L6
  .line 558
    const v2, -11184811
    goto :L3
.end method

.method sp(F)I
  .registers 3
  .prologue
  .line 106
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->svc:Landroid/accessibilityservice/AccessibilityService;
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
  .line 651
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->tracking:Z
  .line 652
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->velocityTracker:Landroid/view/VelocityTracker;
    if-eqz v0, :L0
  .line 653
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->velocityTracker:Landroid/view/VelocityTracker;
    invoke-virtual { v0 }, Landroid/view/VelocityTracker;->recycle()V
  .line 654
    const/4 v0, 0
    iput-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->velocityTracker:Landroid/view/VelocityTracker;
  :L0
  .line 656
    return-void
.end method

.method text(FIZ)Landroid/widget/TextView;
  .registers 7
  .prologue
  .line 119
    new-instance v1, Landroid/widget/TextView;
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->svc:Landroid/accessibilityservice/AccessibilityService;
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
  .line 531
    new-instance v0, Ljava/util/Date;
    invoke-direct { v0, p1, p2 }, Ljava/util/Date;-><init>(J)V
  .line 532
    invoke-static { p1, p2 }, Landroid/text/format/DateUtils;->isToday(J)Z
    move-result v1
    if-eqz v1, :L1
  .line 533
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-static { v1 }, Landroid/text/format/DateFormat;->getTimeFormat(Landroid/content/Context;)Ljava/text/DateFormat;
    move-result-object v1
    invoke-virtual { v1, v0 }, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;
    move-result-object v0
  :L0
  .line 535
    return-object v0
  :L1
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->svc:Landroid/accessibilityservice/AccessibilityService;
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
  .line 247
    const/high16 v0, 0x41600000
    const v1, -6908266
    const/4 v2, 1
    invoke-virtual { p0, v0, v1, v2 }, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->text(FIZ)Landroid/widget/TextView;
    move-result-object v0
  .line 248
    const v1, -14145496
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setBackgroundColor(I)V
  .line 249
    const/high16 v1, 0x40a00000
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->dp(F)I
    move-result v1
    invoke-virtual { v0, v1, v3, v3, v3 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 250
    invoke-virtual { v0, p1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 251
    return-object v0
.end method

.method updateExpandedViewPos(I)V
  .registers 5
  .prologue
  .line 817
    iget v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->statusBarH:I
  .line 818
    iget v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->displayH:I
  .line 820
    iget-boolean v2, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->expandedVisible:Z
    if-nez v2, :L1
  .line 821
    neg-int v0, v0
    iput v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->trackingPosition:I
  .line 822
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->slider:Landroid/widget/FrameLayout;
    iget v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->panelH:I
    neg-int v1, v1
    int-to-float v1, v1
    invoke-virtual { v0, v1 }, Landroid/widget/FrameLayout;->setTranslationY(F)V
  :L0
  .line 841
    return-void
  :L1
  .line 826
    const/16 v2, -10001
    if-ne p1, v2, :L3
    move v0, v1
  :L2
  .line 838
    iput v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->trackingPosition:I
  .line 840
    iget-object v2, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->slider:Landroid/widget/FrameLayout;
    sub-int/2addr v0, v1
    int-to-float v0, v0
    invoke-virtual { v2, v0 }, Landroid/widget/FrameLayout;->setTranslationY(F)V
    goto :L0
  :L3
  .line 828
    const/16 v2, -10000
    if-ne p1, v2, :L4
  .line 829
    iget v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->trackingPosition:I
    goto :L2
  :L4
  .line 831
    if-gt p1, v0, :L6
  :L5
  .line 836
    sub-int/2addr v0, v1
    sub-int v0, p1, v0
    goto :L2
  :L6
    move p1, v0
  .line 834
    goto :L5
.end method

.method updateNetworkName(ZLjava/lang/String;ZLjava/lang/String;)V
  .catch Ljava/lang/Throwable; { :L3 .. :L4 } :L9
  .registers 10
  .prologue
    const/4 v1, 1
  .line 286
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3 }, Ljava/lang/StringBuilder;-><init>()V
  .line 287
    const/4 v2, 0
  .line 288
    if-eqz p3, :L0
    if-eqz p4, :L0
  .line 289
    invoke-virtual { v3, p4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move v2, v1
  :L0
  .line 292
    if-eqz p1, :L2
    if-eqz p2, :L2
  .line 293
    if-eqz v2, :L1
  .line 294
    const/16 v0, 10
    invoke-virtual { v3, v0 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  :L1
  .line 296
    invoke-virtual { v3, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move v2, v1
  :L2
  .line 299
    if-nez v2, :L6
  :L3
  .line 301
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->svc:Landroid/accessibilityservice/AccessibilityService;
    const-string v4, "phone"
    invoke-virtual { v0, v4 }, Landroid/accessibilityservice/AccessibilityService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/telephony/TelephonyManager;
    invoke-virtual { v0 }, Landroid/telephony/TelephonyManager;->getNetworkOperatorName()Ljava/lang/String;
    move-result-object v0
  .line 302
    if-eqz v0, :L10
    invoke-virtual { v0 }, Ljava/lang/String;->length()I
    move-result v4
    if-lez v4, :L10
  .line 303
    invoke-virtual { v3, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  :L4
    move v0, v1
  :L5
    move v2, v0
  :L6
  .line 310
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->carrier:Landroid/widget/TextView;
    if-eqz v2, :L8
    invoke-virtual { v3 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
  :L7
    invoke-virtual { v1, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 311
    return-void
  :L8
  .line 310
    const-string v0, "(No service)"
    goto :L7
  :L9
  .line 306
    move-exception v0
    goto :L6
  :L10
    move v0, v2
    goto :L5
.end method
