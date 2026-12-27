.class public Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;
.super Ljava/lang/Object;
.source "KkGrow.java"

.field private anim:Landroid/animation/ObjectAnimator;

.field private auto:I

.field private big:Landroid/view/View;

.field private bigH:I

.field private curH:I

.field private final density:F

.field private expanded:Z

.field private final maxH:I

.field final row:Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRow;

.field private small:Landroid/view/View;

.field private final smallH:I

.field private userExpanded:Z

.field private userLocked:Z

.method public constructor <init>(Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRow;)V
  .registers 4
  .prologue
  .line 21
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 17
    const/4 v0, -1
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->auto:I
  .line 22
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->row:Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRow;
  .line 23
    invoke-virtual { p1 }, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRow;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v0
    iget v0, v0, Landroid/util/DisplayMetrics;->density:F
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->density:F
  .line 24
    const/high16 v0, 0x42800000
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->density:F
    mul-float/2addr v0, v1
    invoke-static { v0 }, Ljava/lang/Math;->round(F)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->smallH:I
  .line 25
    const/high16 v0, 0x43800000
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->density:F
    mul-float/2addr v0, v1
    invoke-static { v0 }, Ljava/lang/Math;->round(F)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->maxH:I
  .line 26
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->smallH:I
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->curH:I
  .line 27
    return-void
.end method

.method static synthetic access$000(Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;)Landroid/animation/ObjectAnimator;
  .registers 2
  .prologue
  .line 12
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->anim:Landroid/animation/ObjectAnimator;
    return-object v0
.end method

.method static synthetic access$002(Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;Landroid/animation/ObjectAnimator;)Landroid/animation/ObjectAnimator;
  .registers 2
  .prologue
  .line 12
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->anim:Landroid/animation/ObjectAnimator;
    return-object p1
.end method

.method private animateTo(I)V
  .registers 6
  .prologue
  .line 139
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->cancel()V
  .line 140
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->curH:I
    if-ne v0, p1, :L1
  :L0
  .line 163
    return-void
  :L1
  .line 143
    const-string v0, "contentHeight"
    const/4 v1, 2
    new-array v1, v1, [I
    const/4 v2, 0
    iget v3, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->curH:I
    aput v3, v1, v2
    const/4 v2, 1
    aput p1, v1, v2
    invoke-static { p0, v0, v1 }, Landroid/animation/ObjectAnimator;->ofInt(Ljava/lang/Object;Ljava/lang/String;[I)Landroid/animation/ObjectAnimator;
    move-result-object v0
  .line 144
    const-wide/16 v2, 250
    invoke-virtual { v0, v2, v3 }, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;
  .line 145
    new-instance v1, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow$1;
    invoke-direct { v1, p0, v0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow$1;-><init>(Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;Landroid/animation/ObjectAnimator;)V
    invoke-virtual { v0, v1 }, Landroid/animation/ObjectAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V
  .line 154
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->anim:Landroid/animation/ObjectAnimator;
  .line 155
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->row:Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRow;
    new-instance v2, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow$2;
    invoke-direct { v2, p0, v0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow$2;-><init>(Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;Landroid/animation/ObjectAnimator;)V
    invoke-virtual { v1, v2 }, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRow;->post(Ljava/lang/Runnable;)Z
    goto :L0
.end method

.method private apply()V
  .registers 8
  .prologue
    const/16 v4, 8
    const/high16 v6, 0x40400000
    const/high16 v5, 0x3f800000
    const/4 v2, 0
  .line 86
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->row:Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRow;
    iget-object v0, v0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRow;->content:Landroid/widget/LinearLayout;
    invoke-virtual { v0 }, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
    check-cast v0, Landroid/view/ViewGroup$MarginLayoutParams;
  .line 87
    if-nez v0, :L1
  :L0
  .line 105
    return-void
  :L1
  .line 90
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->big:Landroid/view/View;
    if-nez v1, :L2
  .line 91
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->smallH:I
    iput v1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->height:I
  .line 92
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->density:F
    mul-float/2addr v1, v6
    invoke-static { v1 }, Ljava/lang/Math;->round(F)I
    move-result v1
    iput v1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I
    goto :L0
  :L2
  .line 95
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->curH:I
    iget v3, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->smallH:I
    if-le v1, v3, :L8
    const/4 v1, 1
  :L3
  .line 96
    iget v3, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->curH:I
    iput v3, v0, Landroid/view/ViewGroup$MarginLayoutParams;->height:I
  .line 97
    if-eqz v1, :L9
    move v3, v2
  :L4
    iput v3, v0, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I
  .line 98
    iget-object v3, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->small:Landroid/view/View;
    if-eqz v1, :L10
    move v0, v4
  :L5
    invoke-virtual { v3, v0 }, Landroid/view/View;->setVisibility(I)V
  .line 99
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->big:Landroid/view/View;
    if-eqz v1, :L11
  :L6
    invoke-virtual { v0, v2 }, Landroid/view/View;->setVisibility(I)V
  .line 101
    if-eqz v1, :L12
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->bigH:I
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->smallH:I
    if-le v0, v1, :L12
  .line 102
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->curH:I
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->smallH:I
    sub-int/2addr v0, v1
    int-to-float v0, v0
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->bigH:I
    iget v2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->smallH:I
    sub-int/2addr v1, v2
    int-to-float v1, v1
    div-float/2addr v0, v1
    const/high16 v1, 0x40200000
    mul-float/2addr v0, v1
    const/high16 v1, 0x3f000000
    add-float/2addr v0, v1
    invoke-static { v5, v0 }, Ljava/lang/Math;->min(FF)F
    move-result v0
  :L7
  .line 104
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->big:Landroid/view/View;
    invoke-virtual { v1, v0 }, Landroid/view/View;->setAlpha(F)V
    goto :L0
  :L8
    move v1, v2
  .line 95
    goto :L3
  :L9
  .line 97
    iget v3, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->density:F
    mul-float/2addr v3, v6
    invoke-static { v3 }, Ljava/lang/Math;->round(F)I
    move-result v3
    goto :L4
  :L10
    move v0, v2
  .line 98
    goto :L5
  :L11
    move v2, v4
  .line 99
    goto :L6
  :L12
    move v0, v5
    goto :L7
.end method

.method private cancel()V
  .registers 3
  .prologue
  .line 166
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->anim:Landroid/animation/ObjectAnimator;
  .line 167
    const/4 v1, 0
    iput-object v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->anim:Landroid/animation/ObjectAnimator;
  .line 168
    if-eqz v0, :L0
  .line 169
    invoke-virtual { v0 }, Landroid/animation/ObjectAnimator;->cancel()V
  :L0
  .line 171
    return-void
.end method

.method private setExpanded(Z)V
  .registers 3
  .prologue
  .line 129
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->expanded:Z
    if-ne v0, p1, :L1
  :L0
  .line 136
    return-void
  :L1
  .line 132
    iput-boolean p1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->expanded:Z
  .line 133
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->big:Landroid/view/View;
    if-eqz v0, :L0
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->bigH:I
    if-lez v0, :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->row:Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRow;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRow;->isShown()Z
    move-result v0
    if-eqz v0, :L0
  .line 134
    if-eqz p1, :L3
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->bigH:I
  :L2
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->animateTo(I)V
    goto :L0
  :L3
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->smallH:I
    goto :L2
.end method

.method private take()Landroid/widget/LinearLayout;
  .registers 5
  .prologue
    const/4 v3, 0
  .line 30
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->row:Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRow;
    iget-object v0, v0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRow;->content:Landroid/widget/LinearLayout;
  .line 31
    new-instance v1, Landroid/widget/LinearLayout;
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->row:Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRow;
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRow;->getContext()Landroid/content/Context;
    move-result-object v2
    invoke-direct { v1, v2 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
  .line 32
    invoke-virtual { v0 }, Landroid/widget/LinearLayout;->getOrientation()I
    move-result v2
    invoke-virtual { v1, v2 }, Landroid/widget/LinearLayout;->setOrientation(I)V
  .line 33
    invoke-virtual { v0 }, Landroid/widget/LinearLayout;->getGravity()I
    move-result v2
    invoke-virtual { v1, v2 }, Landroid/widget/LinearLayout;->setGravity(I)V
  :L0
  .line 34
    invoke-virtual { v0 }, Landroid/widget/LinearLayout;->getChildCount()I
    move-result v2
    if-lez v2, :L1
  .line 35
    invoke-virtual { v0, v3 }, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;
    move-result-object v2
  .line 36
    invoke-virtual { v0, v3 }, Landroid/widget/LinearLayout;->removeViewAt(I)V
  .line 37
    invoke-virtual { v1, v2 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    goto :L0
  :L1
  .line 39
    return-object v1
.end method

.method public autoExpand(Z)V
  .registers 4
  .prologue
  .line 112
    if-eqz p1, :L2
    const/4 v0, 1
  :L0
  .line 113
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->auto:I
    if-ne v0, v1, :L3
  :L1
  .line 121
    return-void
  :L2
  .line 112
    const/4 v0, 0
    goto :L0
  :L3
  .line 116
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->auto:I
  .line 117
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->userLocked:Z
    if-nez v0, :L1
    if-nez p1, :L4
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->userExpanded:Z
    if-nez v0, :L1
  :L4
  .line 120
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->setExpanded(Z)V
    goto :L1
.end method

.method public beginPinch()V
  .registers 2
  .prologue
  .line 195
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->userLocked:Z
  .line 196
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->cancel()V
  .line 197
    return-void
.end method

.method public bind(Landroid/service/notification/StatusBarNotification;)V
  .registers 7
  .prologue
    const/4 v1, 0
    const/4 v2, 0
    const/4 v4, -1
  .line 43
    invoke-virtual { p1 }, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;
    move-result-object v0
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkTpl;->canExpand(Landroid/app/Notification;)Z
    move-result v0
  .line 44
    iput-object v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->small:Landroid/view/View;
  .line 45
    iput-object v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->big:Landroid/view/View;
  .line 46
    if-eqz v0, :L1
  .line 47
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->row:Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRow;
    const/4 v1, 1
    iput-boolean v1, v0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRow;->expanded:Z
  .line 48
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->row:Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRow;
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRow;->bindOne(Landroid/service/notification/StatusBarNotification;)V
  .line 49
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->take()Landroid/widget/LinearLayout;
    move-result-object v0
  .line 50
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->row:Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRow;
    iput-boolean v2, v1, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRow;->expanded:Z
  .line 51
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->row:Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRow;
    invoke-virtual { v1, p1 }, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRow;->bindOne(Landroid/service/notification/StatusBarNotification;)V
  .line 52
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->take()Landroid/widget/LinearLayout;
    move-result-object v1
    iput-object v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->small:Landroid/view/View;
  .line 53
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->big:Landroid/view/View;
  .line 54
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->row:Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRow;
    iget-object v0, v0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRow;->content:Landroid/widget/LinearLayout;
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->small:Landroid/view/View;
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;
    iget v3, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->smallH:I
    invoke-direct { v2, v4, v3 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v0, v1, v2 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 55
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->row:Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRow;
    iget-object v0, v0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRow;->content:Landroid/widget/LinearLayout;
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->big:Landroid/view/View;
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v3, -2
    invoke-direct { v2, v4, v3 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v0, v1, v2 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  :L0
  .line 61
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->apply()V
  .line 62
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->row:Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRow;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRow;->requestLayout()V
  .line 63
    return-void
  :L1
  .line 57
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->row:Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRow;
    iput-boolean v2, v0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRow;->expanded:Z
  .line 58
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->row:Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRow;
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRow;->bindOne(Landroid/service/notification/StatusBarNotification;)V
  .line 59
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->smallH:I
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->curH:I
    goto :L0
.end method

.method public endPinch(ZZ)V
  .registers 4
  .prologue
  .line 200
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->userLocked:Z
  .line 201
    iput-boolean p1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->expanded:Z
  .line 202
    iput-boolean p2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->userExpanded:Z
  .line 203
    if-eqz p1, :L1
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->bigH:I
  :L0
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->animateTo(I)V
  .line 204
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->row:Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRow;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRow;->requestLayout()V
  .line 205
    return-void
  :L1
  .line 203
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->smallH:I
    goto :L0
.end method

.method public getBigHeight()I
  .registers 2
  .prologue
  .line 182
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->bigH:I
    return v0
.end method

.method public getContentHeight()I
  .registers 2
  .prologue
  .line 186
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->curH:I
    return v0
.end method

.method public getSmallHeight()I
  .registers 2
  .prologue
  .line 178
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->smallH:I
    return v0
.end method

.method public isExpandable()Z
  .registers 2
  .prologue
  .line 174
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->big:Landroid/view/View;
    if-eqz v0, :L1
    const/4 v0, 1
  :L0
    return v0
  :L1
    const/4 v0, 0
    goto :L0
.end method

.method public measure(I)V
  .registers 7
  .prologue
    const/4 v4, 0
  .line 67
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->big:Landroid/view/View;
    if-nez v0, :L1
  :L0
  .line 83
    return-void
  :L1
  .line 70
    invoke-static { p1 }, Landroid/view/View$MeasureSpec;->getSize(I)I
    move-result v0
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->smallH:I
    sub-int/2addr v0, v1
  .line 71
    if-lez v0, :L2
  .line 72
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->big:Landroid/view/View;
    invoke-virtual { v1 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v1
  .line 73
    const/4 v2, -2
    iput v2, v1, Landroid/view/ViewGroup$LayoutParams;->height:I
  .line 74
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->big:Landroid/view/View;
    const/high16 v3, 0x40000000
    invoke-static { v0, v3 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v0
  .line 75
    invoke-static { v4, v4 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v3
  .line 74
    invoke-virtual { v2, v0, v3 }, Landroid/view/View;->measure(II)V
  .line 76
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->smallH:I
    iget v2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->maxH:I
    iget-object v3, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->big:Landroid/view/View;
    invoke-virtual { v3 }, Landroid/view/View;->getMeasuredHeight()I
    move-result v3
    invoke-static { v2, v3 }, Ljava/lang/Math;->min(II)I
    move-result v2
    invoke-static { v0, v2 }, Ljava/lang/Math;->max(II)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->bigH:I
  .line 77
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->bigH:I
    iput v0, v1, Landroid/view/ViewGroup$LayoutParams;->height:I
  :L2
  .line 79
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->userLocked:Z
    if-nez v0, :L4
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->anim:Landroid/animation/ObjectAnimator;
    if-nez v0, :L4
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->bigH:I
    if-lez v0, :L4
  .line 80
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->expanded:Z
    if-eqz v0, :L5
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->bigH:I
  :L3
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->curH:I
  :L4
  .line 82
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->apply()V
    goto :L0
  :L5
  .line 80
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->smallH:I
    goto :L3
.end method

.method public setContentHeight(I)V
  .registers 3
  .prologue
  .line 190
    iput p1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->curH:I
  .line 191
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->row:Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRow;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRow;->requestLayout()V
  .line 192
    return-void
.end method

.method public userExpand(Z)V
  .registers 2
  .prologue
  .line 124
    iput-boolean p1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->userExpanded:Z
  .line 125
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->setExpanded(Z)V
  .line 126
    return-void
.end method

.method public wants()Z
  .registers 3
  .prologue
  .line 108
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->big:Landroid/view/View;
    if-eqz v0, :L2
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->expanded:Z
    if-nez v0, :L0
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->userLocked:Z
    if-nez v0, :L0
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->curH:I
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkGrow;->smallH:I
    if-le v0, v1, :L2
  :L0
    const/4 v0, 1
  :L1
    return v0
  :L2
    const/4 v0, 0
    goto :L1
.end method
