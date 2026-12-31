.class final Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker;
.super Ljava/lang/Object;
.source "Jt41Ticker.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker$Host;,
    Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker$Entry;
  }
.end annotation

.field private final static ADVANCE_MS:I = 5000

.field private final static QUEUE:I = 3

.field private final advance:Ljava/lang/Runnable;

.field private current:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker$Entry;

.field private final handler:Landroid/os/Handler;

.field private final host:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker$Host;

.field private final queue:Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/ArrayList",
      "<",
      "Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker$Entry;",
      ">;"
    }
  .end annotation
.end field

.field private final svc:Landroid/accessibilityservice/AccessibilityService;

.field private window:Landroid/widget/FrameLayout;

.field private final wm:Landroid/view/WindowManager;

.method constructor <init>(Landroid/accessibilityservice/AccessibilityService;Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker$Host;)V
  .registers 5
  .prologue
  .line 48
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 36
    new-instance v0, Landroid/os/Handler;
    invoke-static { }, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;
    move-result-object v1
    invoke-direct { v0, v1 }, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker;->handler:Landroid/os/Handler;
  .line 37
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker;->queue:Ljava/util/ArrayList;
  .line 41
    new-instance v0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker$1;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker$1;-><init>(Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker;->advance:Ljava/lang/Runnable;
  .line 49
    iput-object p1, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker;->svc:Landroid/accessibilityservice/AccessibilityService;
  .line 50
    iput-object p2, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker;->host:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker$Host;
  .line 51
    const-string v0, "window"
    invoke-virtual { p1, v0 }, Landroid/accessibilityservice/AccessibilityService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/view/WindowManager;
    iput-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker;->wm:Landroid/view/WindowManager;
  .line 52
    return-void
.end method

.method static synthetic access$000(Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker;)V
  .registers 1
  .prologue
  .line 21
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker;->advance()V
    return-void
.end method

.method private advance()V
  .catch Ljava/lang/Throwable; { :L2 .. :L3 } :L5
  .registers 9
  .prologue
    const/4 v7, -1
    const/4 v6, 0
  .line 87
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker;->handler:Landroid/os/Handler;
    iget-object v1, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker;->advance:Ljava/lang/Runnable;
    invoke-virtual { v0, v1 }, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V
  .line 88
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker;->queue:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->isEmpty()Z
    move-result v0
    if-eqz v0, :L1
  .line 89
    iput-object v6, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker;->current:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker$Entry;
  .line 90
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker;->close()V
  :L0
  .line 115
    return-void
  :L1
  .line 93
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker;->queue:Ljava/util/ArrayList;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker$Entry;
    iput-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker;->current:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker$Entry;
  .line 94
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker;->window:Landroid/widget/FrameLayout;
    if-nez v0, :L4
  .line 95
    new-instance v0, Landroid/widget/FrameLayout;
    iget-object v1, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-direct { v0, v1 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker;->window:Landroid/widget/FrameLayout;
  .line 96
    new-instance v0, Landroid/view/WindowManager$LayoutParams;
    iget-object v1, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker;->svc:Landroid/accessibilityservice/AccessibilityService;
    const/high16 v2, 0x43b40000
    invoke-static { v1, v2 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41R;->dp(Landroid/content/Context;F)I
    move-result v1
    iget-object v2, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker;->svc:Landroid/accessibilityservice/AccessibilityService;
    const/high16 v3, 0x42800000
    invoke-static { v2, v3 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41R;->dp(Landroid/content/Context;F)I
    move-result v2
    const/16 v3, 2032
    const v4, 16778024
    const/4 v5, -3
    invoke-direct/range { v0 .. v5 }, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V
  .line 98
    const/16 v1, 85
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I
  .line 99
    const-string v1, "NotificationTicker"
    invoke-virtual { v0, v1 }, Landroid/view/WindowManager$LayoutParams;->setTitle(Ljava/lang/CharSequence;)V
  :L2
  .line 101
    iget-object v1, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker;->wm:Landroid/view/WindowManager;
    iget-object v2, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker;->window:Landroid/widget/FrameLayout;
    invoke-interface { v1, v2, v0 }, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  :L3
  .line 107
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker;->host:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker$Host;
    const/4 v1, 1
    invoke-interface { v0, v1 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker$Host;->onTicking(Z)V
  :L4
  .line 109
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker;->window:Landroid/widget/FrameLayout;
    invoke-virtual { v0 }, Landroid/widget/FrameLayout;->removeAllViews()V
  .line 110
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker;->current:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker$Entry;
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker;->makeView(Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker$Entry;)Landroid/view/View;
    move-result-object v0
  .line 111
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/view/View;->setAlpha(F)V
  .line 112
    iget-object v1, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker;->window:Landroid/widget/FrameLayout;
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;
    invoke-direct { v2, v7, v7 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v1, v0, v2 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 113
    invoke-virtual { v0 }, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    const/high16 v1, 0x3f800000
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    const-wide/16 v2, 300
    invoke-virtual { v0, v2, v3 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
  .line 114
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker;->handler:Landroid/os/Handler;
    iget-object v1, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker;->advance:Ljava/lang/Runnable;
    const-wide/16 v2, 5000
    invoke-virtual { v0, v1, v2, v3 }, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    goto :L0
  :L5
  .line 102
    move-exception v0
  .line 103
    iput-object v6, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker;->window:Landroid/widget/FrameLayout;
  .line 104
    iput-object v6, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker;->current:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker$Entry;
    goto/16 :L0
.end method

.method private close()V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L3
  .registers 3
  .prologue
  .line 118
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker;->window:Landroid/widget/FrameLayout;
    if-eqz v0, :L2
  :L0
  .line 120
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker;->wm:Landroid/view/WindowManager;
    iget-object v1, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker;->window:Landroid/widget/FrameLayout;
    invoke-interface { v0, v1 }, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
  :L1
  .line 124
    const/4 v0, 0
    iput-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker;->window:Landroid/widget/FrameLayout;
  .line 125
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker;->host:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker$Host;
    const/4 v1, 0
    invoke-interface { v0, v1 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker$Host;->onTicking(Z)V
  :L2
  .line 127
    return-void
  :L3
  .line 121
    move-exception v0
    goto :L1
.end method

.method private makeView(Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker$Entry;)Landroid/view/View;
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L5
  .registers 16
  .prologue
    const/high16 v13, 0x3f800000
    const/4 v12, 0
    const/high16 v11, 0x41400000
    const/4 v10, -1
    const/high16 v9, 0x42800000
  .line 131
    iget-object v0, p1, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker$Entry;->n:Landroid/service/notification/StatusBarNotification;
    invoke-virtual { v0 }, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;
    move-result-object v1
  .line 132
    new-instance v2, Landroid/widget/LinearLayout;
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-direct { v2, v0 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
  .line 133
    const/16 v0, 80
    invoke-virtual { v2, v0 }, Landroid/widget/LinearLayout;->setGravity(I)V
  .line 134
    const/4 v0, 0
  :L0
  .line 136
    invoke-virtual { v1 }, Landroid/app/Notification;->getLargeIcon()Landroid/graphics/drawable/Icon;
    move-result-object v3
    if-eqz v3, :L2
  .line 137
    invoke-virtual { v1 }, Landroid/app/Notification;->getLargeIcon()Landroid/graphics/drawable/Icon;
    move-result-object v0
    iget-object v3, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker;->svc:Landroid/accessibilityservice/AccessibilityService;
    iget-object v4, p1, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker$Entry;->n:Landroid/service/notification/StatusBarNotification;
    invoke-virtual { v4 }, Landroid/service/notification/StatusBarNotification;->getPackageName()Ljava/lang/String;
    move-result-object v4
    const/4 v5, 2
    invoke-virtual { v3, v4, v5 }, Landroid/accessibilityservice/AccessibilityService;->createPackageContext(Ljava/lang/String;I)Landroid/content/Context;
    move-result-object v3
    invoke-virtual { v0, v3 }, Landroid/graphics/drawable/Icon;->loadDrawable(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;
  :L1
    move-result-object v0
  :L2
  .line 143
    if-eqz v0, :L3
  .line 144
    new-instance v3, Landroid/widget/ImageView;
    iget-object v4, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-direct { v3, v4 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
  .line 145
    sget-object v4, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;
    invoke-virtual { v3, v4 }, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V
  .line 146
    invoke-virtual { v3, v0 }, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
  .line 147
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;
    iget-object v5, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-static { v5, v9 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41R;->dp(Landroid/content/Context;F)I
    move-result v5
    iget-object v6, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-static { v6, v9 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41R;->dp(Landroid/content/Context;F)I
    move-result v6
    invoke-direct { v4, v5, v6 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v2, v3, v4 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  :L3
  .line 149
    new-instance v3, Landroid/widget/LinearLayout;
    iget-object v4, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-direct { v3, v4 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
  .line 150
    const/high16 v4, 0xff000000
    invoke-virtual { v3, v4 }, Landroid/widget/LinearLayout;->setBackgroundColor(I)V
  .line 151
    new-instance v4, Landroid/widget/ImageView;
    iget-object v5, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-direct { v4, v5 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
  .line 152
    sget-object v5, Landroid/widget/ImageView$ScaleType;->CENTER_INSIDE:Landroid/widget/ImageView$ScaleType;
    invoke-virtual { v4, v5 }, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V
  .line 153
    iget-object v5, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker;->svc:Landroid/accessibilityservice/AccessibilityService;
    iget-object v6, p1, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker$Entry;->n:Landroid/service/notification/StatusBarNotification;
    invoke-static { v5, v6 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->smallIcon(Landroid/content/Context;Landroid/service/notification/StatusBarNotification;)Landroid/graphics/drawable/Drawable;
    move-result-object v5
    invoke-virtual { v4, v5 }, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
  .line 154
    iget-object v5, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker;->svc:Landroid/accessibilityservice/AccessibilityService;
    const/high16 v6, 0x41a00000
    invoke-static { v5, v6 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41R;->dp(Landroid/content/Context;F)I
    move-result v5
    iget-object v6, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-static { v6, v11 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41R;->dp(Landroid/content/Context;F)I
    move-result v6
    iget-object v7, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker;->svc:Landroid/accessibilityservice/AccessibilityService;
    const/high16 v8, 0x41a00000
    invoke-static { v7, v8 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41R;->dp(Landroid/content/Context;F)I
    move-result v7
    iget-object v8, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-static { v8, v11 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41R;->dp(Landroid/content/Context;F)I
    move-result v8
    invoke-virtual { v4, v5, v6, v7, v8 }, Landroid/widget/ImageView;->setPadding(IIII)V
  .line 155
    iget-object v5, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker;->svc:Landroid/accessibilityservice/AccessibilityService;
    const/high16 v6, 0x41600000
    invoke-static { v5, v6, v10 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41R;->text(Landroid/content/Context;FI)Landroid/widget/TextView;
    move-result-object v5
  .line 156
    invoke-virtual { v5, v12 }, Landroid/widget/TextView;->setSingleLine(Z)V
  .line 157
    const/4 v6, 2
    invoke-virtual { v5, v6 }, Landroid/widget/TextView;->setMaxLines(I)V
  .line 158
    const/16 v6, 16
    invoke-virtual { v5, v6 }, Landroid/widget/TextView;->setGravity(I)V
  .line 159
    iget-object v6, p1, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker$Entry;->text:Ljava/lang/CharSequence;
    invoke-virtual { v5, v6 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 160
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v6, v12, v10, v13 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
  .line 161
    iget-object v7, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-static { v7, v11 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41R;->dp(Landroid/content/Context;F)I
    move-result v7
    iput v7, v6, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I
  .line 162
    if-nez v0, :L6
  .line 163
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;
    iget-object v7, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-static { v7, v9 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41R;->dp(Landroid/content/Context;F)I
    move-result v7
    invoke-direct { v0, v7, v10 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v3, v4, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 164
    invoke-virtual { v3, v5, v6 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  :L4
  .line 169
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;
    iget-object v4, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker;->svc:Landroid/accessibilityservice/AccessibilityService;
    const/high16 v5, 0x42400000
    invoke-static { v4, v5 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41R;->dp(Landroid/content/Context;F)I
    move-result v4
    invoke-direct { v0, v12, v4, v13 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
    invoke-virtual { v2, v3, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 170
    new-instance v0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker$2;
    invoke-direct { v0, p0, v1 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker$2;-><init>(Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker;Landroid/app/Notification;)V
    invoke-virtual { v2, v0 }, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 177
    return-object v2
  :L5
  .line 140
    move-exception v0
  .line 141
    const/4 v0, 0
    goto/16 :L2
  :L6
  .line 166
    invoke-virtual { v3, v5, v6 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 167
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;
    iget-object v5, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-static { v5, v9 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41R;->dp(Landroid/content/Context;F)I
    move-result v5
    invoke-direct { v0, v5, v10 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v3, v4, v0 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    goto :L4
.end method

.method add(Landroid/service/notification/StatusBarNotification;Ljava/lang/CharSequence;)V
  .registers 6
  .prologue
  .line 55
    invoke-virtual { p1 }, Landroid/service/notification/StatusBarNotification;->getKey()Ljava/lang/String;
    move-result-object v0
    const/4 v1, 0
    invoke-virtual { p0, v0, v1 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker;->remove(Ljava/lang/String;Z)V
  .line 56
    new-instance v0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker$Entry;
    const/4 v1, 0
    invoke-direct { v0, v1 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker$Entry;-><init>(Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker$1;)V
  .line 57
    iput-object p1, v0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker$Entry;->n:Landroid/service/notification/StatusBarNotification;
  .line 58
    iput-object p2, v0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker$Entry;->text:Ljava/lang/CharSequence;
  .line 59
    iget-object v1, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker;->queue:Ljava/util/ArrayList;
    invoke-virtual { v1 }, Ljava/util/ArrayList;->size()I
    move-result v1
    const/4 v2, 3
    if-lt v1, v2, :L0
  .line 60
    iget-object v1, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker;->queue:Ljava/util/ArrayList;
    iget-object v2, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker;->queue:Ljava/util/ArrayList;
    invoke-virtual { v2 }, Ljava/util/ArrayList;->size()I
    move-result v2
    add-int/lit8 v2, v2, -1
    invoke-virtual { v1, v2 }, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;
  :L0
  .line 62
    iget-object v1, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker;->queue:Ljava/util/ArrayList;
    invoke-virtual { v1, v0 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  .line 63
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker;->current:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker$Entry;
    if-nez v0, :L1
  .line 64
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker;->advance()V
  :L1
  .line 66
    return-void
.end method

.method halt()V
  .registers 3
  .prologue
  .line 80
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker;->handler:Landroid/os/Handler;
    iget-object v1, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker;->advance:Ljava/lang/Runnable;
    invoke-virtual { v0, v1 }, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V
  .line 81
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker;->queue:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->clear()V
  .line 82
    const/4 v0, 0
    iput-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker;->current:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker$Entry;
  .line 83
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker;->close()V
  .line 84
    return-void
.end method

.method remove(Ljava/lang/String;Z)V
  .registers 5
  .prologue
  .line 69
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker;->queue:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    add-int/lit8 v0, v0, -1
    move v1, v0
  :L0
    if-ltz v1, :L2
  .line 70
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker;->queue:Ljava/util/ArrayList;
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker$Entry;
    iget-object v0, v0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker$Entry;->n:Landroid/service/notification/StatusBarNotification;
    invoke-virtual { v0 }, Landroid/service/notification/StatusBarNotification;->getKey()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v0, p1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L1
  .line 71
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker;->queue:Ljava/util/ArrayList;
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;
  :L1
  .line 69
    add-int/lit8 v0, v1, -1
    move v1, v0
    goto :L0
  :L2
  .line 74
    if-eqz p2, :L3
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker;->current:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker$Entry;
    if-eqz v0, :L3
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker;->current:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker$Entry;
    iget-object v0, v0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker$Entry;->n:Landroid/service/notification/StatusBarNotification;
    invoke-virtual { v0 }, Landroid/service/notification/StatusBarNotification;->getKey()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v0, p1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L3
  .line 75
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Ticker;->advance()V
  :L3
  .line 77
    return-void
.end method
