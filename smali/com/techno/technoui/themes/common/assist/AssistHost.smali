.class public final Lcom/techno/technoui/themes/common/assist/AssistHost;
.super Ljava/lang/Object;
.implements Lcom/techno/technoui/themes/common/assist/AssistBar;
.source "AssistHost.java"

.field private final static MSG_CLOSE_SEARCH_PANEL:I = 1025

.field private final static MSG_OPEN_SEARCH_PANEL:I = 1024

.field private static sHost:Lcom/techno/technoui/themes/common/assist/AssistHost;

.field private bar:Landroid/widget/LinearLayout;

.field private downX:F

.field private downY:F

.field private helper:Lcom/techno/technoui/themes/common/assist/DelegateViewHelper;

.field private longFired:Z

.field private longOn:Z

.field private final longRun:Ljava/lang/Runnable;

.field private final mHandler:Landroid/os/Handler;

.field private panel:Landroid/view/View;

.field private showing:Z

.field private final svc:Landroid/accessibilityservice/AccessibilityService;

.field private swipeOn:Z

.field private final ver:I

.field private final wm:Landroid/view/WindowManager;

.method private constructor <init>(Landroid/accessibilityservice/AccessibilityService;I)V
  .registers 5
  .prologue
  .line 78
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 39
    new-instance v0, Lcom/techno/technoui/themes/common/assist/AssistHost$1;
    invoke-static { }, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;
    move-result-object v1
    invoke-direct { v0, p0, v1 }, Lcom/techno/technoui/themes/common/assist/AssistHost$1;-><init>(Lcom/techno/technoui/themes/common/assist/AssistHost;Landroid/os/Looper;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/common/assist/AssistHost;->mHandler:Landroid/os/Handler;
  .line 167
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/common/assist/AssistHost;->swipeOn:Z
  .line 172
    new-instance v0, Lcom/techno/technoui/themes/common/assist/AssistHost$2;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/common/assist/AssistHost$2;-><init>(Lcom/techno/technoui/themes/common/assist/AssistHost;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/common/assist/AssistHost;->longRun:Ljava/lang/Runnable;
  .line 79
    iput-object p1, p0, Lcom/techno/technoui/themes/common/assist/AssistHost;->svc:Landroid/accessibilityservice/AccessibilityService;
  .line 80
    iput p2, p0, Lcom/techno/technoui/themes/common/assist/AssistHost;->ver:I
  .line 81
    const-string v0, "window"
    invoke-virtual { p1, v0 }, Landroid/accessibilityservice/AccessibilityService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/view/WindowManager;
    iput-object v0, p0, Lcom/techno/technoui/themes/common/assist/AssistHost;->wm:Landroid/view/WindowManager;
  .line 82
    return-void
.end method

.method static synthetic access$000(Lcom/techno/technoui/themes/common/assist/AssistHost;)Landroid/view/View;
  .registers 2
  .prologue
  .line 25
    iget-object v0, p0, Lcom/techno/technoui/themes/common/assist/AssistHost;->panel:Landroid/view/View;
    return-object v0
.end method

.method static synthetic access$100(Lcom/techno/technoui/themes/common/assist/AssistHost;)Z
  .registers 2
  .prologue
  .line 25
    invoke-direct { p0 }, Lcom/techno/technoui/themes/common/assist/AssistHost;->isAssistantAvailable()Z
    move-result v0
    return v0
.end method

.method static synthetic access$1000(Lcom/techno/technoui/themes/common/assist/AssistHost;)Landroid/os/Handler;
  .registers 2
  .prologue
  .line 25
    iget-object v0, p0, Lcom/techno/technoui/themes/common/assist/AssistHost;->mHandler:Landroid/os/Handler;
    return-object v0
.end method

.method static synthetic access$200(Lcom/techno/technoui/themes/common/assist/AssistHost;Z)V
  .registers 2
  .prologue
  .line 25
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/common/assist/AssistHost;->show(Z)V
    return-void
.end method

.method static synthetic access$300(Lcom/techno/technoui/themes/common/assist/AssistHost;)V
  .registers 1
  .prologue
  .line 25
    invoke-direct { p0 }, Lcom/techno/technoui/themes/common/assist/AssistHost;->onShowSearchPanel()V
    return-void
.end method

.method static synthetic access$400(Lcom/techno/technoui/themes/common/assist/AssistHost;)Z
  .registers 2
  .prologue
  .line 25
    iget-boolean v0, p0, Lcom/techno/technoui/themes/common/assist/AssistHost;->showing:Z
    return v0
.end method

.method static synthetic access$500(Lcom/techno/technoui/themes/common/assist/AssistHost;)V
  .registers 1
  .prologue
  .line 25
    invoke-direct { p0 }, Lcom/techno/technoui/themes/common/assist/AssistHost;->onHideSearchPanel()V
    return-void
.end method

.method static synthetic access$602(Lcom/techno/technoui/themes/common/assist/AssistHost;Z)Z
  .registers 2
  .prologue
  .line 25
    iput-boolean p1, p0, Lcom/techno/technoui/themes/common/assist/AssistHost;->longFired:Z
    return p1
.end method

.method static synthetic access$700(Lcom/techno/technoui/themes/common/assist/AssistHost;)Landroid/widget/LinearLayout;
  .registers 2
  .prologue
  .line 25
    iget-object v0, p0, Lcom/techno/technoui/themes/common/assist/AssistHost;->bar:Landroid/widget/LinearLayout;
    return-object v0
.end method

.method static synthetic access$800(Lcom/techno/technoui/themes/common/assist/AssistHost;)V
  .registers 1
  .prologue
  .line 25
    invoke-direct { p0 }, Lcom/techno/technoui/themes/common/assist/AssistHost;->launchAssistAction()V
    return-void
.end method

.method static synthetic access$900(Lcom/techno/technoui/themes/common/assist/AssistHost;II)Z
  .registers 4
  .prologue
  .line 25
    invoke-direct { p0, p1, p2 }, Lcom/techno/technoui/themes/common/assist/AssistHost;->isInContentArea(II)Z
    move-result v0
    return v0
.end method

.method private attach(Landroid/widget/LinearLayout;)V
  .registers 7
  .prologue
  .line 111
    iput-object p1, p0, Lcom/techno/technoui/themes/common/assist/AssistHost;->bar:Landroid/widget/LinearLayout;
  .line 112
    invoke-virtual { p1 }, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { p1 }, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;
    move-result-object v1
    const-string v2, "dimen"
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v4, "as"
    invoke-virtual { v3, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    iget v4, p0, Lcom/techno/technoui/themes/common/assist/AssistHost;->ver:I
    invoke-virtual { v3, v4 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v3
    const-string v4, "_navbar_search_up_threshhold"
    invoke-virtual { v3, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual { v3 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v3
    invoke-static { v1, v2, v3 }, Lcom/techno/technoui/themes/common/util/KP;->r(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getDimension(I)F
    move-result v0
  .line 113
    new-instance v1, Lcom/techno/technoui/themes/common/assist/DelegateViewHelper;
    invoke-direct { v1, p1, v0 }, Lcom/techno/technoui/themes/common/assist/DelegateViewHelper;-><init>(Landroid/view/View;F)V
    iput-object v1, p0, Lcom/techno/technoui/themes/common/assist/AssistHost;->helper:Lcom/techno/technoui/themes/common/assist/DelegateViewHelper;
  .line 114
    iget-object v0, p0, Lcom/techno/technoui/themes/common/assist/AssistHost;->helper:Lcom/techno/technoui/themes/common/assist/DelegateViewHelper;
    invoke-virtual { v0, p0 }, Lcom/techno/technoui/themes/common/assist/DelegateViewHelper;->setBar(Lcom/techno/technoui/themes/common/assist/AssistHost;)V
  .line 115
    iget-object v0, p0, Lcom/techno/technoui/themes/common/assist/AssistHost;->helper:Lcom/techno/technoui/themes/common/assist/DelegateViewHelper;
    iget-object v1, p0, Lcom/techno/technoui/themes/common/assist/AssistHost;->panel:Landroid/view/View;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/common/assist/DelegateViewHelper;->setDelegateView(Landroid/view/View;)V
  .line 116
    return-void
.end method

.method private cancelLong()V
  .registers 3
  .prologue
  .line 185
    iget-object v0, p0, Lcom/techno/technoui/themes/common/assist/AssistHost;->mHandler:Landroid/os/Handler;
    iget-object v1, p0, Lcom/techno/technoui/themes/common/assist/AssistHost;->longRun:Ljava/lang/Runnable;
    invoke-virtual { v0, v1 }, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V
  .line 186
    return-void
.end method

.method private delegate(Landroid/view/MotionEvent;)Z
  .registers 11
  .prologue
    const/4 v8, 2
    const/high16 v5, 0x41c00000
    const/4 v2, 1
    const/4 v1, 0
  .line 129
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getAction()I
    move-result v3
  .line 130
    if-nez v3, :L12
  .line 131
    iput-boolean v1, p0, Lcom/techno/technoui/themes/common/assist/AssistHost;->longFired:Z
  .line 132
    invoke-direct { p0 }, Lcom/techno/technoui/themes/common/assist/AssistHost;->cancelLong()V
  .line 133
    iget-object v0, p0, Lcom/techno/technoui/themes/common/assist/AssistHost;->bar:Landroid/widget/LinearLayout;
    invoke-virtual { v0 }, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/assist/AssistHost;->mode(Landroid/content/Context;)Ljava/lang/String;
    move-result-object v4
  .line 134
    const-string v0, "swipe"
    invoke-virtual { v0, v4 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L0
    const-string v0, "both"
    invoke-virtual { v0, v4 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L9
  :L0
    move v0, v2
  :L1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/common/assist/AssistHost;->swipeOn:Z
  .line 135
    const-string v0, "long_home"
    invoke-virtual { v0, v4 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L2
    const-string v0, "both"
    invoke-virtual { v0, v4 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L10
  :L2
    move v0, v2
  :L3
    iput-boolean v0, p0, Lcom/techno/technoui/themes/common/assist/AssistHost;->longOn:Z
  .line 136
    iget-object v4, p0, Lcom/techno/technoui/themes/common/assist/AssistHost;->helper:Lcom/techno/technoui/themes/common/assist/DelegateViewHelper;
    iget-boolean v0, p0, Lcom/techno/technoui/themes/common/assist/AssistHost;->swipeOn:Z
    if-nez v0, :L11
    move v0, v2
  :L4
    invoke-virtual { v4, v0 }, Lcom/techno/technoui/themes/common/assist/DelegateViewHelper;->setDisabled(Z)V
  .line 137
    iget-boolean v0, p0, Lcom/techno/technoui/themes/common/assist/AssistHost;->longOn:Z
    if-eqz v0, :L5
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/common/assist/AssistHost;->isHome(Landroid/view/MotionEvent;)Z
    move-result v0
    if-eqz v0, :L5
  .line 138
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getRawX()F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/common/assist/AssistHost;->downX:F
  .line 139
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getRawY()F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/common/assist/AssistHost;->downY:F
  .line 140
    iget-object v0, p0, Lcom/techno/technoui/themes/common/assist/AssistHost;->mHandler:Landroid/os/Handler;
    iget-object v4, p0, Lcom/techno/technoui/themes/common/assist/AssistHost;->longRun:Ljava/lang/Runnable;
    invoke-static { }, Landroid/view/ViewConfiguration;->getLongPressTimeout()I
    move-result v5
    int-to-long v6, v5
    invoke-virtual { v0, v4, v6, v7 }, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
  :L5
  .line 154
    if-eqz v3, :L6
    if-ne v3, v8, :L7
  :L6
  .line 155
    invoke-direct { p0 }, Lcom/techno/technoui/themes/common/assist/AssistHost;->region()V
  :L7
  .line 157
    iget-boolean v0, p0, Lcom/techno/technoui/themes/common/assist/AssistHost;->longFired:Z
    if-eqz v0, :L16
  :L8
  .line 163
    return v2
  :L9
    move v0, v1
  .line 134
    goto :L1
  :L10
    move v0, v1
  .line 135
    goto :L3
  :L11
    move v0, v1
  .line 136
    goto :L4
  :L12
  .line 142
    if-ne v3, v8, :L14
  .line 143
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getRawX()F
    move-result v0
    iget v4, p0, Lcom/techno/technoui/themes/common/assist/AssistHost;->downX:F
    sub-float/2addr v0, v4
    invoke-static { v0 }, Ljava/lang/Math;->abs(F)F
    move-result v0
    cmpl-float v0, v0, v5
    if-gtz v0, :L13
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getRawY()F
    move-result v0
    iget v4, p0, Lcom/techno/technoui/themes/common/assist/AssistHost;->downY:F
    sub-float/2addr v0, v4
    invoke-static { v0 }, Ljava/lang/Math;->abs(F)F
    move-result v0
    cmpl-float v0, v0, v5
    if-lez v0, :L5
  :L13
  .line 144
    invoke-direct { p0 }, Lcom/techno/technoui/themes/common/assist/AssistHost;->cancelLong()V
    goto :L5
  :L14
  .line 146
    if-eq v3, v2, :L15
    const/4 v0, 3
    if-ne v3, v0, :L5
  :L15
  .line 147
    invoke-direct { p0 }, Lcom/techno/technoui/themes/common/assist/AssistHost;->cancelLong()V
  .line 148
    iget-boolean v0, p0, Lcom/techno/technoui/themes/common/assist/AssistHost;->longFired:Z
  .line 149
    iput-boolean v1, p0, Lcom/techno/technoui/themes/common/assist/AssistHost;->longFired:Z
  .line 150
    if-eqz v0, :L5
    goto :L8
  :L16
  .line 160
    iget-boolean v0, p0, Lcom/techno/technoui/themes/common/assist/AssistHost;->swipeOn:Z
    if-nez v0, :L17
    move v2, v1
  .line 161
    goto :L8
  :L17
  .line 163
    iget-object v0, p0, Lcom/techno/technoui/themes/common/assist/AssistHost;->helper:Lcom/techno/technoui/themes/common/assist/DelegateViewHelper;
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/common/assist/DelegateViewHelper;->onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    move-result v2
    goto :L8
.end method

.method public static detached(Landroid/widget/LinearLayout;)V
  .registers 2
  .prologue
  .line 258
    sget-object v0, Lcom/techno/technoui/themes/common/assist/AssistHost;->sHost:Lcom/techno/technoui/themes/common/assist/AssistHost;
    if-eqz v0, :L0
    sget-object v0, Lcom/techno/technoui/themes/common/assist/AssistHost;->sHost:Lcom/techno/technoui/themes/common/assist/AssistHost;
    iget-object v0, v0, Lcom/techno/technoui/themes/common/assist/AssistHost;->bar:Landroid/widget/LinearLayout;
    if-ne v0, p0, :L0
  .line 259
    sget-object v0, Lcom/techno/technoui/themes/common/assist/AssistHost;->sHost:Lcom/techno/technoui/themes/common/assist/AssistHost;
    invoke-direct { v0 }, Lcom/techno/technoui/themes/common/assist/AssistHost;->release()V
  .line 260
    const/4 v0, 0
    sput-object v0, Lcom/techno/technoui/themes/common/assist/AssistHost;->sHost:Lcom/techno/technoui/themes/common/assist/AssistHost;
  :L0
  .line 262
    return-void
.end method

.method private fadeBar(F)V
  .registers 6
  .prologue
  .line 386
    iget v0, p0, Lcom/techno/technoui/themes/common/assist/AssistHost;->ver:I
    const/16 v1, 44
    if-ne v0, v1, :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/common/assist/AssistHost;->bar:Landroid/widget/LinearLayout;
    if-nez v0, :L1
  :L0
  .line 392
    return-void
  :L1
  .line 389
    const/4 v0, 0
  :L2
    iget-object v1, p0, Lcom/techno/technoui/themes/common/assist/AssistHost;->bar:Landroid/widget/LinearLayout;
    invoke-virtual { v1 }, Landroid/widget/LinearLayout;->getChildCount()I
    move-result v1
    if-ge v0, v1, :L0
  .line 390
    iget-object v1, p0, Lcom/techno/technoui/themes/common/assist/AssistHost;->bar:Landroid/widget/LinearLayout;
    invoke-virtual { v1, v0 }, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v1
    invoke-virtual { v1, p1 }, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v1
    const-wide/16 v2, 200
    invoke-virtual { v1, v2, v3 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
  .line 389
    add-int/lit8 v0, v0, 1
    goto :L2
.end method

.method private static get(Landroid/widget/LinearLayout;)Lcom/techno/technoui/themes/common/assist/AssistHost;
  .registers 5
  .prologue
    const/4 v1, 0
  .line 85
    invoke-virtual { p0 }, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;
    move-result-object v0
  .line 86
    instance-of v2, v0, Landroid/accessibilityservice/AccessibilityService;
    if-nez v2, :L1
    move-object v0, v1
  :L0
  .line 107
    return-object v0
  :L1
  .line 89
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/assist/AssistHost;->versionFor(Landroid/content/Context;)I
    move-result v2
  .line 90
    if-nez v2, :L2
    move-object v0, v1
  .line 91
    goto :L0
  :L2
  .line 93
    sget-object v3, Lcom/techno/technoui/themes/common/assist/AssistHost;->sHost:Lcom/techno/technoui/themes/common/assist/AssistHost;
    if-eqz v3, :L4
    sget-object v3, Lcom/techno/technoui/themes/common/assist/AssistHost;->sHost:Lcom/techno/technoui/themes/common/assist/AssistHost;
    iget v3, v3, Lcom/techno/technoui/themes/common/assist/AssistHost;->ver:I
    if-ne v3, v2, :L3
    sget-object v3, Lcom/techno/technoui/themes/common/assist/AssistHost;->sHost:Lcom/techno/technoui/themes/common/assist/AssistHost;
    iget-object v3, v3, Lcom/techno/technoui/themes/common/assist/AssistHost;->svc:Landroid/accessibilityservice/AccessibilityService;
    if-eq v3, v0, :L4
  :L3
  .line 94
    sget-object v3, Lcom/techno/technoui/themes/common/assist/AssistHost;->sHost:Lcom/techno/technoui/themes/common/assist/AssistHost;
    invoke-direct { v3 }, Lcom/techno/technoui/themes/common/assist/AssistHost;->release()V
  .line 95
    sput-object v1, Lcom/techno/technoui/themes/common/assist/AssistHost;->sHost:Lcom/techno/technoui/themes/common/assist/AssistHost;
  :L4
  .line 97
    sget-object v3, Lcom/techno/technoui/themes/common/assist/AssistHost;->sHost:Lcom/techno/technoui/themes/common/assist/AssistHost;
    if-nez v3, :L6
  .line 98
    new-instance v3, Lcom/techno/technoui/themes/common/assist/AssistHost;
    check-cast v0, Landroid/accessibilityservice/AccessibilityService;
    invoke-direct { v3, v0, v2 }, Lcom/techno/technoui/themes/common/assist/AssistHost;-><init>(Landroid/accessibilityservice/AccessibilityService;I)V
  .line 99
    invoke-direct { v3 }, Lcom/techno/technoui/themes/common/assist/AssistHost;->updateSearchPanel()Z
    move-result v0
    if-nez v0, :L5
    move-object v0, v1
  .line 100
    goto :L0
  :L5
  .line 102
    sput-object v3, Lcom/techno/technoui/themes/common/assist/AssistHost;->sHost:Lcom/techno/technoui/themes/common/assist/AssistHost;
  :L6
  .line 104
    sget-object v0, Lcom/techno/technoui/themes/common/assist/AssistHost;->sHost:Lcom/techno/technoui/themes/common/assist/AssistHost;
    iget-object v0, v0, Lcom/techno/technoui/themes/common/assist/AssistHost;->bar:Landroid/widget/LinearLayout;
    if-eq v0, p0, :L7
  .line 105
    sget-object v0, Lcom/techno/technoui/themes/common/assist/AssistHost;->sHost:Lcom/techno/technoui/themes/common/assist/AssistHost;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/common/assist/AssistHost;->attach(Landroid/widget/LinearLayout;)V
  :L7
  .line 107
    sget-object v0, Lcom/techno/technoui/themes/common/assist/AssistHost;->sHost:Lcom/techno/technoui/themes/common/assist/AssistHost;
    goto :L0
.end method

.method public static intercept(Landroid/widget/LinearLayout;Landroid/view/MotionEvent;)Z
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L3
  .registers 4
  .prologue
    invoke-static { }, Lcom/techno/technoui/themes/common/lockscreen/LockScreen;->holding()Z
    move-result v0
    if-eqz v0, :unlocked
    const/4 v0, 0
    return v0
  :unlocked
    const/4 v0, 0
  :L0
  .line 121
    invoke-static { p0 }, Lcom/techno/technoui/themes/common/assist/AssistHost;->get(Landroid/widget/LinearLayout;)Lcom/techno/technoui/themes/common/assist/AssistHost;
    move-result-object v1
  .line 122
    if-eqz v1, :L2
    invoke-direct { v1, p1 }, Lcom/techno/technoui/themes/common/assist/AssistHost;->delegate(Landroid/view/MotionEvent;)Z
  :L1
    move-result v1
    if-eqz v1, :L2
    const/4 v0, 1
  :L2
  .line 124
    return v0
  :L3
  .line 123
    move-exception v1
    goto :L2
.end method

.method private isAssistantAvailable()Z
  .registers 2
  .prologue
  .line 340
    iget-object v0, p0, Lcom/techno/technoui/themes/common/assist/AssistHost;->panel:Landroid/view/View;
    instance-of v0, v0, Lcom/techno/technoui/themes/icsmr/assist/SearchPanelView41;
    if-eqz v0, :L1
  .line 341
    iget-object v0, p0, Lcom/techno/technoui/themes/common/assist/AssistHost;->panel:Landroid/view/View;
    check-cast v0, Lcom/techno/technoui/themes/icsmr/assist/SearchPanelView41;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/icsmr/assist/SearchPanelView41;->isAssistantAvailable()Z
    move-result v0
  :L0
  .line 345
    return v0
  :L1
  .line 342
    iget-object v0, p0, Lcom/techno/technoui/themes/common/assist/AssistHost;->panel:Landroid/view/View;
    instance-of v0, v0, Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42;
    if-eqz v0, :L2
  .line 343
    iget-object v0, p0, Lcom/techno/technoui/themes/common/assist/AssistHost;->panel:Landroid/view/View;
    check-cast v0, Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42;->isAssistantAvailable()Z
    move-result v0
    goto :L0
  :L2
  .line 345
    iget-object v0, p0, Lcom/techno/technoui/themes/common/assist/AssistHost;->panel:Landroid/view/View;
    check-cast v0, Lcom/techno/technoui/themes/keylimepie/assist/SearchPanelView44;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/assist/SearchPanelView44;->isAssistantAvailable()Z
    move-result v0
    goto :L0
.end method

.method private isHome(Landroid/view/MotionEvent;)Z
  .catch Ljava/lang/Throwable; { :L1 .. :L2 } :L5
  .registers 9
  .prologue
    const/4 v2, 1
    const/4 v1, 0
  .line 190
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v3
  .line 191
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v4
    move v0, v1
  :L0
  .line 192
    iget-object v5, p0, Lcom/techno/technoui/themes/common/assist/AssistHost;->bar:Landroid/widget/LinearLayout;
    invoke-virtual { v5 }, Landroid/widget/LinearLayout;->getChildCount()I
    move-result v5
    if-ge v0, v5, :L3
  .line 193
    iget-object v5, p0, Lcom/techno/technoui/themes/common/assist/AssistHost;->bar:Landroid/widget/LinearLayout;
    invoke-virtual { v5, v0 }, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;
    move-result-object v5
  .line 194
    invoke-virtual { v5 }, Landroid/view/View;->getLeft()I
    move-result v6
    int-to-float v6, v6
    cmpl-float v6, v3, v6
    if-ltz v6, :L4
    invoke-virtual { v5 }, Landroid/view/View;->getRight()I
    move-result v6
    int-to-float v6, v6
    cmpg-float v6, v3, v6
    if-gez v6, :L4
    invoke-virtual { v5 }, Landroid/view/View;->getTop()I
    move-result v6
    int-to-float v6, v6
    cmpl-float v6, v4, v6
    if-ltz v6, :L4
    invoke-virtual { v5 }, Landroid/view/View;->getBottom()I
    move-result v6
    int-to-float v6, v6
    cmpg-float v6, v4, v6
    if-gez v6, :L4
  :L1
  .line 196
    invoke-virtual { v5 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v0
    const-string v3, "action"
    invoke-virtual { v0, v3 }, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;
    move-result-object v0
  .line 197
    const/4 v3, 1
    invoke-virtual { v0, v3 }, Ljava/lang/reflect/Field;->setAccessible(Z)V
  .line 198
    invoke-virtual { v0, v5 }, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I
  :L2
    move-result v0
    const/4 v3, 2
    if-ne v0, v3, :L3
    move v1, v2
  :L3
  .line 204
    return v1
  :L4
  .line 192
    add-int/lit8 v0, v0, 1
    goto :L0
  :L5
  .line 199
    move-exception v0
    goto :L3
.end method

.method private isInContentArea(II)Z
  .registers 4
  .prologue
  .line 331
    iget-object v0, p0, Lcom/techno/technoui/themes/common/assist/AssistHost;->panel:Landroid/view/View;
    instance-of v0, v0, Lcom/techno/technoui/themes/icsmr/assist/SearchPanelView41;
    if-eqz v0, :L1
  .line 332
    iget-object v0, p0, Lcom/techno/technoui/themes/common/assist/AssistHost;->panel:Landroid/view/View;
    check-cast v0, Lcom/techno/technoui/themes/icsmr/assist/SearchPanelView41;
    invoke-virtual { v0, p1, p2 }, Lcom/techno/technoui/themes/icsmr/assist/SearchPanelView41;->isInContentArea(II)Z
    move-result v0
  :L0
  .line 336
    return v0
  :L1
  .line 333
    iget-object v0, p0, Lcom/techno/technoui/themes/common/assist/AssistHost;->panel:Landroid/view/View;
    instance-of v0, v0, Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42;
    if-eqz v0, :L2
  .line 334
    iget-object v0, p0, Lcom/techno/technoui/themes/common/assist/AssistHost;->panel:Landroid/view/View;
    check-cast v0, Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42;
    invoke-virtual { v0, p1, p2 }, Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42;->isInContentArea(II)Z
    move-result v0
    goto :L0
  :L2
  .line 336
    iget-object v0, p0, Lcom/techno/technoui/themes/common/assist/AssistHost;->panel:Landroid/view/View;
    check-cast v0, Lcom/techno/technoui/themes/keylimepie/assist/SearchPanelView44;
    invoke-virtual { v0, p1, p2 }, Lcom/techno/technoui/themes/keylimepie/assist/SearchPanelView44;->isInContentArea(II)Z
    move-result v0
    goto :L0
.end method

.method private launchAssistAction()V
  .catch Ljava/lang/Throwable; { :L0 .. :L3 } :L4
  .registers 9
  :L0
  .prologue
  .line 209
    iget-object v0, p0, Lcom/techno/technoui/themes/common/assist/AssistHost;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/assist/AssistIntent;->get(Landroid/content/Context;)Landroid/content/Intent;
    move-result-object v0
  .line 210
    if-nez v0, :L2
  :L1
  .line 220
    return-void
  :L2
  .line 213
    const/high16 v1, 0x10000000
    invoke-virtual { v0, v1 }, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;
  .line 214
    iget-object v1, p0, Lcom/techno/technoui/themes/common/assist/AssistHost;->svc:Landroid/accessibilityservice/AccessibilityService;
    iget-object v2, p0, Lcom/techno/technoui/themes/common/assist/AssistHost;->svc:Landroid/accessibilityservice/AccessibilityService;
    iget-object v3, p0, Lcom/techno/technoui/themes/common/assist/AssistHost;->svc:Landroid/accessibilityservice/AccessibilityService;
    const-string v4, "anim"
    new-instance v5, Ljava/lang/StringBuilder;
    invoke-direct { v5 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v6, "as"
    invoke-virtual { v5, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    iget v6, p0, Lcom/techno/technoui/themes/common/assist/AssistHost;->ver:I
    invoke-virtual { v5, v6 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v5
    const-string v6, "_search_launch_enter"
    invoke-virtual { v5, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    invoke-virtual { v5 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v5
  .line 215
    invoke-static { v3, v4, v5 }, Lcom/techno/technoui/themes/common/util/KP;->r(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    move-result v3
    iget-object v4, p0, Lcom/techno/technoui/themes/common/assist/AssistHost;->svc:Landroid/accessibilityservice/AccessibilityService;
    const-string v5, "anim"
    new-instance v6, Ljava/lang/StringBuilder;
    invoke-direct { v6 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v7, "as"
    invoke-virtual { v6, v7 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v6
    iget v7, p0, Lcom/techno/technoui/themes/common/assist/AssistHost;->ver:I
    invoke-virtual { v6, v7 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v6
    const-string v7, "_search_launch_exit"
    invoke-virtual { v6, v7 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v6
    invoke-virtual { v6 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v6
  .line 216
    invoke-static { v4, v5, v6 }, Lcom/techno/technoui/themes/common/util/KP;->r(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    move-result v4
  .line 214
    invoke-static { v2, v3, v4 }, Landroid/app/ActivityOptions;->makeCustomAnimation(Landroid/content/Context;II)Landroid/app/ActivityOptions;
    move-result-object v2
  .line 216
    invoke-virtual { v2 }, Landroid/app/ActivityOptions;->toBundle()Landroid/os/Bundle;
    move-result-object v2
  .line 214
    invoke-virtual { v1, v0, v2 }, Landroid/accessibilityservice/AccessibilityService;->startActivity(Landroid/content/Intent;Landroid/os/Bundle;)V
  :L3
    goto :L1
  :L4
  .line 217
    move-exception v0
    goto :L1
.end method

.method static mode(Landroid/content/Context;)Ljava/lang/String;
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L3
  .registers 4
  :L0
  .prologue
  .line 225
    invoke-static { p0 }, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    const-string v1, "nav_assist_trigger"
    const-string v2, "swipe"
    invoke-interface { v0, v1, v2 }, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
  :L1
    move-result-object v0
  :L2
  .line 227
    return-object v0
  :L3
  .line 226
    move-exception v0
  .line 227
    const-string v0, "swipe"
    goto :L2
.end method

.method private onHideSearchPanel()V
  .registers 2
  .prologue
  .line 382
    const/high16 v0, 0x3f800000
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/common/assist/AssistHost;->fadeBar(F)V
  .line 383
    return-void
.end method

.method private onShowSearchPanel()V
  .registers 2
  .prologue
  .line 378
    const/4 v0, 0
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/common/assist/AssistHost;->fadeBar(F)V
  .line 379
    return-void
.end method

.method public static prepPrefs(Landroid/preference/PreferenceActivity;)V
  .registers 3
  .prologue
  .line 233
    invoke-static { p0 }, Lcom/techno/technoui/themes/common/assist/AssistHost;->versionFor(Landroid/content/Context;)I
    move-result v0
    if-nez v0, :L0
  .line 234
    const-string v0, "nav_assist_trigger"
    invoke-virtual { p0, v0 }, Landroid/preference/PreferenceActivity;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;
    move-result-object v0
  .line 235
    if-eqz v0, :L0
  .line 236
    invoke-virtual { p0 }, Landroid/preference/PreferenceActivity;->getPreferenceScreen()Landroid/preference/PreferenceScreen;
    move-result-object v1
    invoke-virtual { v1, v0 }, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z
  :L0
  .line 239
    return-void
.end method

.method private region()V
  .registers 5
  .prologue
    const/4 v1, 0
  .line 243
    iget-object v2, p0, Lcom/techno/technoui/themes/common/assist/AssistHost;->helper:Lcom/techno/technoui/themes/common/assist/DelegateViewHelper;
    iget-object v0, p0, Lcom/techno/technoui/themes/common/assist/AssistHost;->bar:Landroid/widget/LinearLayout;
    invoke-virtual { v0 }, Landroid/widget/LinearLayout;->getHeight()I
    move-result v0
    iget-object v3, p0, Lcom/techno/technoui/themes/common/assist/AssistHost;->bar:Landroid/widget/LinearLayout;
    invoke-virtual { v3 }, Landroid/widget/LinearLayout;->getWidth()I
    move-result v3
    if-le v0, v3, :L2
    const/4 v0, 1
  :L0
    invoke-virtual { v2, v0 }, Lcom/techno/technoui/themes/common/assist/DelegateViewHelper;->setSwapXY(Z)V
  .line 244
    iget-object v0, p0, Lcom/techno/technoui/themes/common/assist/AssistHost;->bar:Landroid/widget/LinearLayout;
    invoke-virtual { v0 }, Landroid/widget/LinearLayout;->getChildCount()I
    move-result v0
  .line 245
    new-array v2, v0, [Landroid/view/View;
  :L1
  .line 246
    if-ge v1, v0, :L3
  .line 247
    iget-object v3, p0, Lcom/techno/technoui/themes/common/assist/AssistHost;->bar:Landroid/widget/LinearLayout;
    invoke-virtual { v3, v1 }, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;
    move-result-object v3
    aput-object v3, v2, v1
  .line 246
    add-int/lit8 v1, v1, 1
    goto :L1
  :L2
    move v0, v1
  .line 243
    goto :L0
  :L3
  .line 249
    iget-object v0, p0, Lcom/techno/technoui/themes/common/assist/AssistHost;->helper:Lcom/techno/technoui/themes/common/assist/DelegateViewHelper;
    invoke-virtual { v0, v2 }, Lcom/techno/technoui/themes/common/assist/DelegateViewHelper;->setInitialTouchRegion([Landroid/view/View;)V
  .line 250
    return-void
.end method

.method private release()V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L2
  .registers 3
  :L0
  .prologue
  .line 266
    iget-object v0, p0, Lcom/techno/technoui/themes/common/assist/AssistHost;->panel:Landroid/view/View;
    if-eqz v0, :L1
  .line 267
    iget-object v0, p0, Lcom/techno/technoui/themes/common/assist/AssistHost;->wm:Landroid/view/WindowManager;
    iget-object v1, p0, Lcom/techno/technoui/themes/common/assist/AssistHost;->panel:Landroid/view/View;
    invoke-interface { v0, v1 }, Landroid/view/WindowManager;->removeViewImmediate(Landroid/view/View;)V
  :L1
  .line 272
    const/4 v0, 0
    iput-object v0, p0, Lcom/techno/technoui/themes/common/assist/AssistHost;->panel:Landroid/view/View;
  .line 273
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/common/assist/AssistHost;->showing:Z
  .line 274
    return-void
  :L2
  .line 269
    move-exception v0
    goto :L1
.end method

.method private setBar(Landroid/view/View;)V
  .registers 3
  .prologue
  .line 321
    instance-of v0, p1, Lcom/techno/technoui/themes/icsmr/assist/SearchPanelView41;
    if-eqz v0, :L1
  .line 322
    check-cast p1, Lcom/techno/technoui/themes/icsmr/assist/SearchPanelView41;
    invoke-virtual { p1, p0 }, Lcom/techno/technoui/themes/icsmr/assist/SearchPanelView41;->setBar(Lcom/techno/technoui/themes/common/assist/AssistBar;)V
  :L0
  .line 328
    return-void
  :L1
  .line 323
    instance-of v0, p1, Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42;
    if-eqz v0, :L2
  .line 324
    check-cast p1, Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42;
    invoke-virtual { p1, p0 }, Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42;->setBar(Lcom/techno/technoui/themes/common/assist/AssistBar;)V
    goto :L0
  :L2
  .line 326
    check-cast p1, Lcom/techno/technoui/themes/keylimepie/assist/SearchPanelView44;
    invoke-virtual { p1, p0 }, Lcom/techno/technoui/themes/keylimepie/assist/SearchPanelView44;->setBar(Lcom/techno/technoui/themes/common/assist/AssistBar;)V
    goto :L0
.end method

.method private show(Z)V
  .registers 4
  .prologue
    const/4 v1, 1
  .line 349
    iput-boolean p1, p0, Lcom/techno/technoui/themes/common/assist/AssistHost;->showing:Z
  .line 350
    iget-object v0, p0, Lcom/techno/technoui/themes/common/assist/AssistHost;->panel:Landroid/view/View;
    instance-of v0, v0, Lcom/techno/technoui/themes/icsmr/assist/SearchPanelView41;
    if-eqz v0, :L1
  .line 351
    iget-object v0, p0, Lcom/techno/technoui/themes/common/assist/AssistHost;->panel:Landroid/view/View;
    check-cast v0, Lcom/techno/technoui/themes/icsmr/assist/SearchPanelView41;
    invoke-virtual { v0, p1, v1 }, Lcom/techno/technoui/themes/icsmr/assist/SearchPanelView41;->show(ZZ)V
  :L0
  .line 357
    return-void
  :L1
  .line 352
    iget-object v0, p0, Lcom/techno/technoui/themes/common/assist/AssistHost;->panel:Landroid/view/View;
    instance-of v0, v0, Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42;
    if-eqz v0, :L2
  .line 353
    iget-object v0, p0, Lcom/techno/technoui/themes/common/assist/AssistHost;->panel:Landroid/view/View;
    check-cast v0, Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42;
    invoke-virtual { v0, p1, v1 }, Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42;->show(ZZ)V
    goto :L0
  :L2
  .line 355
    iget-object v0, p0, Lcom/techno/technoui/themes/common/assist/AssistHost;->panel:Landroid/view/View;
    check-cast v0, Lcom/techno/technoui/themes/keylimepie/assist/SearchPanelView44;
    invoke-virtual { v0, p1, v1 }, Lcom/techno/technoui/themes/keylimepie/assist/SearchPanelView44;->show(ZZ)V
    goto :L0
.end method

.method public static touch(Landroid/widget/LinearLayout;Landroid/view/MotionEvent;)Z
  .registers 3
  .prologue
  .line 254
    invoke-static { p0, p1 }, Lcom/techno/technoui/themes/common/assist/AssistHost;->intercept(Landroid/widget/LinearLayout;Landroid/view/MotionEvent;)Z
    move-result v0
    return v0
.end method

.method private updateSearchPanel()Z
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L3
  .registers 9
  .prologue
    const/4 v6, 0
  :L0
  .line 279
    new-instance v0, Landroid/widget/LinearLayout;
    iget-object v1, p0, Lcom/techno/technoui/themes/common/assist/AssistHost;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-direct { v0, v1 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
  .line 280
    new-instance v1, Landroid/view/ContextThemeWrapper;
    iget-object v2, p0, Lcom/techno/technoui/themes/common/assist/AssistHost;->svc:Landroid/accessibilityservice/AccessibilityService;
    const v3, 16973931
    invoke-direct { v1, v2, v3 }, Landroid/view/ContextThemeWrapper;-><init>(Landroid/content/Context;I)V
  .line 281
    invoke-static { v1 }, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;
    move-result-object v1
    iget-object v2, p0, Lcom/techno/technoui/themes/common/assist/AssistHost;->svc:Landroid/accessibilityservice/AccessibilityService;
    const-string v3, "layout"
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct { v4 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v5, "as"
    invoke-virtual { v4, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    iget v5, p0, Lcom/techno/technoui/themes/common/assist/AssistHost;->ver:I
    invoke-virtual { v4, v5 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v4
    const-string v5, "_status_bar_search_panel"
    invoke-virtual { v4, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-virtual { v4 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v4
  .line 282
    invoke-static { v2, v3, v4 }, Lcom/techno/technoui/themes/common/util/KP;->r(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    move-result v2
    const/4 v3, 0
  .line 281
    invoke-virtual { v1, v2, v0, v3 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object v7
  .line 283
    new-instance v0, Lcom/techno/technoui/themes/common/assist/AssistHost$3;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/common/assist/AssistHost$3;-><init>(Lcom/techno/technoui/themes/common/assist/AssistHost;)V
    invoke-virtual { v7, v0 }, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V
  .line 296
    const/16 v0, 8
    invoke-virtual { v7, v0 }, Landroid/view/View;->setVisibility(I)V
  .line 297
    new-instance v0, Landroid/view/WindowManager$LayoutParams;
    const/4 v1, -1
    const/4 v2, -1
    const/16 v3, 2032
    const v4, 25166088
    const/4 v5, -3
    invoke-direct/range { v0 .. v5 }, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V
  .line 306
    const v1, 8388691
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I
  .line 307
    const-string v1, "SearchPanel"
    invoke-virtual { v0, v1 }, Landroid/view/WindowManager$LayoutParams;->setTitle(Ljava/lang/CharSequence;)V
  .line 308
    const/16 v1, 49
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->softInputMode:I
  .line 310
    iget-object v1, p0, Lcom/techno/technoui/themes/common/assist/AssistHost;->wm:Landroid/view/WindowManager;
    invoke-interface { v1, v7, v0 }, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 311
    iput-object v7, p0, Lcom/techno/technoui/themes/common/assist/AssistHost;->panel:Landroid/view/View;
  .line 312
    invoke-direct { p0, v7 }, Lcom/techno/technoui/themes/common/assist/AssistHost;->setBar(Landroid/view/View;)V
  :L1
  .line 313
    const/4 v0, 1
  :L2
  .line 316
    return v0
  :L3
  .line 314
    move-exception v0
  .line 315
    const/4 v0, 0
    iput-object v0, p0, Lcom/techno/technoui/themes/common/assist/AssistHost;->panel:Landroid/view/View;
    move v0, v6
  .line 316
    goto :L2
.end method

.method static versionFor(Landroid/content/Context;)I
  .catch Ljava/lang/Throwable; { :L0 .. :L4 } :L5
  .registers 4
  :L0
  .prologue
  .line 62
    invoke-static { p0 }, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    const-string v1, "theme"
    const-string v2, "android_40"
    invoke-interface { v0, v1, v2 }, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
  .line 63
    const-string v1, "android_41"
    invoke-virtual { v1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L2
  .line 64
    const/16 v0, 41
  :L1
  .line 75
    return v0
  :L2
  .line 66
    const-string v1, "android_41_43"
    invoke-virtual { v1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L3
  .line 67
    const/16 v0, 42
    goto :L1
  :L3
  .line 69
    const-string v1, "android_44"
    invoke-virtual { v1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
  :L4
    move-result v0
    if-eqz v0, :L6
  .line 70
    const/16 v0, 44
    goto :L1
  :L5
  .line 72
    move-exception v0
  :L6
  .line 75
    const/4 v0, 0
    goto :L1
.end method

.method public animateCollapsePanels(I)V
  .registers 3
  .prologue
  .line 371
    const/4 v0, 1
    if-ne p1, v0, :L0
  .line 372
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/common/assist/AssistHost;->hideSearchPanel()V
  :L0
  .line 374
    return-void
.end method

.method public hideSearchPanel()V
  .registers 3
  .prologue
    const/16 v1, 1025
  .line 366
    iget-object v0, p0, Lcom/techno/technoui/themes/common/assist/AssistHost;->mHandler:Landroid/os/Handler;
    invoke-virtual { v0, v1 }, Landroid/os/Handler;->removeMessages(I)V
  .line 367
    iget-object v0, p0, Lcom/techno/technoui/themes/common/assist/AssistHost;->mHandler:Landroid/os/Handler;
    invoke-virtual { v0, v1 }, Landroid/os/Handler;->sendEmptyMessage(I)Z
  .line 368
    return-void
.end method

.method showSearchPanel()V
  .registers 3
  .prologue
    const/16 v1, 1024
  .line 361
    iget-object v0, p0, Lcom/techno/technoui/themes/common/assist/AssistHost;->mHandler:Landroid/os/Handler;
    invoke-virtual { v0, v1 }, Landroid/os/Handler;->removeMessages(I)V
  .line 362
    iget-object v0, p0, Lcom/techno/technoui/themes/common/assist/AssistHost;->mHandler:Landroid/os/Handler;
    invoke-virtual { v0, v1 }, Landroid/os/Handler;->sendEmptyMessage(I)Z
  .line 363
    return-void
.end method
