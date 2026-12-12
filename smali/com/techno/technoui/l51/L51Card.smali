.class public Lcom/techno/technoui/l51/L51Card;
.super Landroid/view/ViewGroup;
.source "L51Card.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/techno/technoui/l51/L51Card$Host;
  }
.end annotation

.field final static DIVIDER:I = 687865856

.field final static ESCAPE_MAX:I = 400

.field final static ESCAPE_MIN:I = 200

.field final static EXPAND_MS:I = 360

.field final static RIPPLE:I = 520093696

.field final static SNAP:I = 150

.field final static TEXT1:I = -570425344

.field final static TEXT2:I = -1979711488

.field big:Landroid/view/View;

.field bigH:I

.field final ctx:Landroid/content/Context;

.field curH:F

.field downX:F

.field downY:F

.field dragExpand:Z

.field expandable:Z

.field expanded:Z

.field final fastOutLinearIn:Landroid/view/animation/Interpolator;

.field final fastOutSlowIn:Landroid/view/animation/Interpolator;

.field heightAnim:Landroid/animation/ValueAnimator;

.field final host:Lcom/techno/technoui/l51/L51Card$Host;

.field final sbn:Landroid/service/notification/StatusBarNotification;

.field small:Landroid/view/View;

.field smallH:I

.field swiping:Z

.field userExpanded:Z

.field vt:Landroid/view/VelocityTracker;

.field vx:F

.method public constructor <init>(Landroid/content/Context;Landroid/service/notification/StatusBarNotification;Lcom/techno/technoui/l51/L51Card$Host;Z)V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L6
  .registers 11
  .prologue
    const/4 v5, 0
    const/4 v2, 0
    const/4 v1, 1
  .line 78
    invoke-direct { p0, p1 }, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;)V
  .line 79
    iput-object p1, p0, Lcom/techno/technoui/l51/L51Card;->ctx:Landroid/content/Context;
  .line 80
    iput-object p2, p0, Lcom/techno/technoui/l51/L51Card;->sbn:Landroid/service/notification/StatusBarNotification;
  .line 81
    iput-object p3, p0, Lcom/techno/technoui/l51/L51Card;->host:Lcom/techno/technoui/l51/L51Card$Host;
  .line 82
    const v0, 17563661
    invoke-static { p1, v0 }, Landroid/view/animation/AnimationUtils;->loadInterpolator(Landroid/content/Context;I)Landroid/view/animation/Interpolator;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/l51/L51Card;->fastOutSlowIn:Landroid/view/animation/Interpolator;
  .line 83
    const v0, 17563663
    invoke-static { p1, v0 }, Landroid/view/animation/AnimationUtils;->loadInterpolator(Landroid/content/Context;I)Landroid/view/animation/Interpolator;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/l51/L51Card;->fastOutLinearIn:Landroid/view/animation/Interpolator;
  .line 84
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;
    invoke-direct { v0 }, Landroid/graphics/drawable/GradientDrawable;-><init>()V
  .line 85
    const v3, -328966
    invoke-virtual { v0, v3 }, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V
  .line 86
    const/high16 v3, 0x40000000
    invoke-static { p1, v3 }, Lcom/techno/technoui/l51/L51Res;->dp(Landroid/content/Context;F)I
    move-result v3
    int-to-float v3, v3
    invoke-virtual { v0, v3 }, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V
  .line 87
    new-instance v3, Landroid/graphics/drawable/RippleDrawable;
    const/high16 v4, 0x1f000000
    invoke-static { v4 }, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;
    move-result-object v4
    invoke-direct { v3, v4, v0, v5 }, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V
    invoke-virtual { p0, v3 }, Lcom/techno/technoui/l51/L51Card;->setBackground(Landroid/graphics/drawable/Drawable;)V
  .line 88
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/l51/L51Card;->setClickable(Z)V
  .line 89
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/l51/L51Card;->setClipChildren(Z)V
  .line 90
    const/high16 v0, 0x42800000
    invoke-static { p1, v0 }, Lcom/techno/technoui/l51/L51Res;->dp(Landroid/content/Context;F)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/l51/L51Card;->smallH:I
  .line 91
    invoke-virtual { p2 }, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;
  .line 93
    const/4 v0, 0
  :L0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/l51/L51Card;->build(Z)Landroid/view/View;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/l51/L51Card;->small:Landroid/view/View;
  .line 94
    const/4 v0, 1
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/l51/L51Card;->build(Z)Landroid/view/View;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/l51/L51Card;->big:Landroid/view/View;
  :L1
  .line 99
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Card;->small:Landroid/view/View;
    if-nez v0, :L2
  .line 100
    invoke-virtual { p0 }, Lcom/techno/technoui/l51/L51Card;->fallback()Landroid/view/View;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/l51/L51Card;->small:Landroid/view/View;
  :L2
  .line 102
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Card;->small:Landroid/view/View;
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/l51/L51Card;->addView(Landroid/view/View;)V
  .line 103
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Card;->big:Landroid/view/View;
    if-eqz v0, :L7
    move v0, v1
  :L3
    iput-boolean v0, p0, Lcom/techno/technoui/l51/L51Card;->expandable:Z
  .line 104
    iget-boolean v0, p0, Lcom/techno/technoui/l51/L51Card;->expandable:Z
    if-eqz v0, :L4
  .line 105
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Card;->big:Landroid/view/View;
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/l51/L51Card;->addView(Landroid/view/View;)V
  .line 106
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Card;->big:Landroid/view/View;
    const/4 v3, 0
    invoke-virtual { v0, v3 }, Landroid/view/View;->setAlpha(F)V
  :L4
  .line 108
    new-instance v0, Lcom/techno/technoui/l51/L51Card$1;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/l51/L51Card$1;-><init>(Lcom/techno/technoui/l51/L51Card;)V
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/l51/L51Card;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 114
    invoke-virtual { p0, v5 }, Lcom/techno/technoui/l51/L51Card;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V
  .line 115
    iput-boolean v2, p0, Lcom/techno/technoui/l51/L51Card;->userExpanded:Z
  .line 116
    if-eqz p4, :L8
    iget-boolean v0, p0, Lcom/techno/technoui/l51/L51Card;->expandable:Z
    if-eqz v0, :L8
  :L5
    iput-boolean v1, p0, Lcom/techno/technoui/l51/L51Card;->expanded:Z
  .line 117
    const/high16 v0, 0xbf800000
    iput v0, p0, Lcom/techno/technoui/l51/L51Card;->curH:F
  .line 118
    return-void
  :L6
  .line 95
    move-exception v0
  .line 96
    invoke-virtual { p0 }, Lcom/techno/technoui/l51/L51Card;->fallback()Landroid/view/View;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/l51/L51Card;->small:Landroid/view/View;
  .line 97
    iput-object v5, p0, Lcom/techno/technoui/l51/L51Card;->big:Landroid/view/View;
    goto :L1
  :L7
    move v0, v2
  .line 103
    goto :L3
  :L8
    move v1, v2
  .line 116
    goto :L5
.end method

.method alphaForOffset(F)F
  .registers 7
  .prologue
    const/4 v4, 0
    const/high16 v1, 0x3f800000
  .line 613
    invoke-virtual { p0 }, Lcom/techno/technoui/l51/L51Card;->getWidth()I
    move-result v0
    int-to-float v0, v0
  .line 614
    const/high16 v2, 0x3f000000
    mul-float/2addr v0, v2
  .line 615
    invoke-static { p1 }, Ljava/lang/Math;->abs(F)F
    move-result v2
  .line 617
    cmpl-float v3, v2, v4
    if-ltz v3, :L1
  .line 618
    div-float v0, v2, v0
    sub-float v0, v1, v0
  :L0
  .line 620
    invoke-static { v1, v0 }, Ljava/lang/Math;->min(FF)F
    move-result v0
    invoke-static { v4, v0 }, Ljava/lang/Math;->max(FF)F
    move-result v0
    return v0
  :L1
    move v0, v1
    goto :L0
.end method

.method appLabel()Ljava/lang/CharSequence;
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L3
  .registers 5
  :L0
  .prologue
  .line 133
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Card;->ctx:Landroid/content/Context;
    invoke-virtual { v0 }, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Card;->ctx:Landroid/content/Context;
    invoke-virtual { v1 }, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;
    move-result-object v1
    iget-object v2, p0, Lcom/techno/technoui/l51/L51Card;->sbn:Landroid/service/notification/StatusBarNotification;
    invoke-virtual { v2 }, Landroid/service/notification/StatusBarNotification;->getPackageName()Ljava/lang/String;
    move-result-object v2
    const/4 v3, 0
    invoke-virtual { v1, v2, v3 }, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/content/pm/PackageManager;->getApplicationLabel(Landroid/content/pm/ApplicationInfo;)Ljava/lang/CharSequence;
  :L1
    move-result-object v0
  :L2
  .line 135
    return-object v0
  :L3
  .line 134
    move-exception v0
  .line 135
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Card;->sbn:Landroid/service/notification/StatusBarNotification;
    invoke-virtual { v0 }, Landroid/service/notification/StatusBarNotification;->getPackageName()Ljava/lang/String;
    move-result-object v0
    goto :L2
.end method

.method applyFade()V
  .registers 8
  .prologue
    const/4 v3, 4
    const/4 v4, 0
    const/4 v2, 0
    const/high16 v1, 0x3f800000
  .line 529
    iget-boolean v0, p0, Lcom/techno/technoui/l51/L51Card;->expandable:Z
    if-nez v0, :L1
  .line 530
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Card;->small:Landroid/view/View;
    invoke-virtual { v0, v1 }, Landroid/view/View;->setAlpha(F)V
  :L0
  .line 539
    return-void
  :L1
  .line 533
    iget v0, p0, Lcom/techno/technoui/l51/L51Card;->bigH:I
    iget v5, p0, Lcom/techno/technoui/l51/L51Card;->smallH:I
    if-ne v0, v5, :L6
    iget-boolean v0, p0, Lcom/techno/technoui/l51/L51Card;->expanded:Z
    if-eqz v0, :L5
    move v0, v1
  :L2
  .line 535
    iget-object v5, p0, Lcom/techno/technoui/l51/L51Card;->small:Landroid/view/View;
    sub-float v6, v1, v0
    invoke-virtual { v5, v6 }, Landroid/view/View;->setAlpha(F)V
  .line 536
    iget-object v5, p0, Lcom/techno/technoui/l51/L51Card;->big:Landroid/view/View;
    invoke-virtual { v5, v0 }, Landroid/view/View;->setAlpha(F)V
  .line 537
    iget-object v5, p0, Lcom/techno/technoui/l51/L51Card;->small:Landroid/view/View;
    cmpl-float v1, v0, v1
    if-ltz v1, :L7
    move v1, v3
  :L3
    invoke-virtual { v5, v1 }, Landroid/view/View;->setVisibility(I)V
  .line 538
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Card;->big:Landroid/view/View;
    cmpg-float v0, v0, v2
    if-gtz v0, :L8
  :L4
    invoke-virtual { v1, v3 }, Landroid/view/View;->setVisibility(I)V
    goto :L0
  :L5
    move v0, v2
  .line 533
    goto :L2
  :L6
    iget v0, p0, Lcom/techno/technoui/l51/L51Card;->curH:F
    iget v5, p0, Lcom/techno/technoui/l51/L51Card;->smallH:I
    int-to-float v5, v5
    sub-float/2addr v0, v5
    iget v5, p0, Lcom/techno/technoui/l51/L51Card;->bigH:I
    iget v6, p0, Lcom/techno/technoui/l51/L51Card;->smallH:I
    sub-int/2addr v5, v6
    int-to-float v5, v5
    div-float/2addr v0, v5
    invoke-static { v1, v0 }, Ljava/lang/Math;->min(FF)F
    move-result v0
    invoke-static { v2, v0 }, Ljava/lang/Math;->max(FF)F
    move-result v0
    goto :L2
  :L7
    move v1, v4
  .line 537
    goto :L3
  :L8
    move v3, v4
  .line 538
    goto :L4
.end method

.method build(Z)Landroid/view/View;
  .catch Ljava/lang/Throwable; { :L5 .. :L6 } :L7
  .catch Ljava/lang/Throwable; { :L18 .. :L19 } :L86
  .catch Ljava/lang/Throwable; { :L46 .. :L48 } :L85
  .catch Ljava/lang/Throwable; { :L74 .. :L75 } :L85
  .catch Ljava/lang/Throwable; { :L78 .. :L79 } :L81
  .registers 30
  .prologue
  .line 159
    move-object/from16 v0, p0
    iget-object v4, v0, Lcom/techno/technoui/l51/L51Card;->sbn:Landroid/service/notification/StatusBarNotification;
    invoke-virtual { v4 }, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;
    move-result-object v15
  .line 160
    iget-object v0, v15, Landroid/app/Notification;->extras:Landroid/os/Bundle;
    move-object/from16 v16, v0
  .line 162
    if-eqz p1, :L3
    iget-object v4, v15, Landroid/app/Notification;->bigContentView:Landroid/widget/RemoteViews;
  :L0
  .line 163
    iget-object v5, v15, Landroid/app/Notification;->contentView:Landroid/widget/RemoteViews;
    if-eqz v5, :L4
    const-string v5, "android.template"
    move-object/from16 v0, v16
    invoke-virtual { v0, v5 }, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v5
    if-nez v5, :L4
    const/4 v5, 1
  :L1
  .line 164
    if-eqz v5, :L9
  .line 165
    if-nez v4, :L5
  .line 166
    const/4 v4, 0
  :L2
  .line 452
    return-object v4
  :L3
  .line 162
    iget-object v4, v15, Landroid/app/Notification;->contentView:Landroid/widget/RemoteViews;
    goto :L0
  :L4
  .line 163
    const/4 v5, 0
    goto :L1
  :L5
  .line 169
    invoke-virtual/range { p0 .. p0 }, Lcom/techno/technoui/l51/L51Card;->pkgContext()Landroid/content/Context;
    move-result-object v5
    move-object/from16 v0, p0
    invoke-virtual { v4, v5, v0 }, Landroid/widget/RemoteViews;->apply(Landroid/content/Context;Landroid/view/ViewGroup;)Landroid/view/View;
    move-result-object v5
  .line 170
    new-instance v4, Landroid/widget/FrameLayout;
    move-object/from16 v0, p0
    iget-object v6, v0, Lcom/techno/technoui/l51/L51Card;->ctx:Landroid/content/Context;
    invoke-direct { v4, v6 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
  .line 171
    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;
    const/4 v7, -1
    const/4 v8, -2
    invoke-direct { v6, v7, v8 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v4, v5, v6 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  :L6
    goto :L2
  :L7
  .line 173
    move-exception v4
  .line 174
    if-eqz p1, :L8
    const/4 v4, 0
    goto :L2
  :L8
    const/4 v4, 0
    goto :L2
  :L9
  .line 177
    const-string v4, "android.template"
    const-string v5, ""
    move-object/from16 v0, v16
    invoke-virtual { v0, v4, v5 }, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v4
  .line 178
    const-string v5, "BigTextStyle"
    invoke-virtual { v4, v5 }, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z
    move-result v17
  .line 179
    const-string v5, "InboxStyle"
    invoke-virtual { v4, v5 }, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z
    move-result v18
  .line 180
    const-string v5, "BigPictureStyle"
    invoke-virtual { v4, v5 }, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z
    move-result v19
  .line 181
    iget-object v4, v15, Landroid/app/Notification;->actions:[Landroid/app/Notification$Action;
    if-eqz v4, :L11
    iget-object v4, v15, Landroid/app/Notification;->actions:[Landroid/app/Notification$Action;
    array-length v4, v4
    if-lez v4, :L11
    const/4 v4, 1
    move v14, v4
  :L10
  .line 182
    if-eqz p1, :L12
    if-nez v17, :L12
    if-nez v18, :L12
    if-nez v19, :L12
    if-nez v14, :L12
  .line 183
    const/4 v4, 0
    goto :L2
  :L11
  .line 181
    const/4 v4, 0
    move v14, v4
    goto :L10
  :L12
  .line 185
    const-string v4, "android.title"
    move-object/from16 v0, v16
    invoke-virtual { v0, v4 }, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;)Ljava/lang/CharSequence;
    move-result-object v5
  .line 186
    const-string v4, "android.text"
    move-object/from16 v0, v16
    invoke-virtual { v0, v4 }, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;)Ljava/lang/CharSequence;
    move-result-object v8
  .line 187
    const-string v4, "android.subText"
    move-object/from16 v0, v16
    invoke-virtual { v0, v4 }, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;)Ljava/lang/CharSequence;
    move-result-object v13
  .line 188
    const-string v4, "android.infoText"
    move-object/from16 v0, v16
    invoke-virtual { v0, v4 }, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;)Ljava/lang/CharSequence;
    move-result-object v10
  .line 189
    const-string v4, "android.summaryText"
    move-object/from16 v0, v16
    invoke-virtual { v0, v4 }, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;)Ljava/lang/CharSequence;
    move-result-object v12
  .line 190
    if-eqz p1, :L88
  .line 191
    const-string v4, "android.title.big"
    move-object/from16 v0, v16
    invoke-virtual { v0, v4 }, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;)Ljava/lang/CharSequence;
    move-result-object v4
  .line 192
    if-eqz v4, :L88
  :L13
  .line 196
    if-nez v4, :L87
  .line 197
    invoke-virtual/range { p0 .. p0 }, Lcom/techno/technoui/l51/L51Card;->appLabel()Ljava/lang/CharSequence;
    move-result-object v4
    move-object v5, v4
  :L14
  .line 199
    iget v0, v15, Landroid/app/Notification;->number:I
    move/from16 v20, v0
  .line 200
    if-eqz p1, :L15
    if-eqz v17, :L15
  :L15
    const-string v4, "android.progressMax"
    const/4 v6, 0
    move-object/from16 v0, v16
    invoke-virtual { v0, v4, v6 }, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I
    move-result v4
    if-nez v4, :L16
    const-string v4, "android.progressIndeterminate"
    const/4 v6, 0
  .line 201
    move-object/from16 v0, v16
    invoke-virtual { v0, v4, v6 }, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z
    move-result v4
    if-eqz v4, :L49
  :L16
    const/4 v4, 1
    move v6, v4
  :L17
  .line 203
    move-object/from16 v0, p0
    iget-object v4, v0, Lcom/techno/technoui/l51/L51Card;->ctx:Landroid/content/Context;
    const/high16 v7, 0x42800000
    invoke-static { v4, v7 }, Lcom/techno/technoui/l51/L51Res;->dp(Landroid/content/Context;F)I
    move-result v21
  .line 204
    new-instance v9, Landroid/widget/FrameLayout;
    move-object/from16 v0, p0
    iget-object v4, v0, Lcom/techno/technoui/l51/L51Card;->ctx:Landroid/content/Context;
    invoke-direct { v9, v4 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
  .line 207
    new-instance v22, Landroid/widget/FrameLayout;
    move-object/from16 v0, p0
    iget-object v4, v0, Lcom/techno/technoui/l51/L51Card;->ctx:Landroid/content/Context;
    move-object/from16 v0, v22
    invoke-direct { v0, v4 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
  .line 208
    new-instance v7, Landroid/widget/ImageView;
    move-object/from16 v0, p0
    iget-object v4, v0, Lcom/techno/technoui/l51/L51Card;->ctx:Landroid/content/Context;
    invoke-direct { v7, v4 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
  .line 209
    sget-object v4, Landroid/widget/ImageView$ScaleType;->CENTER_INSIDE:Landroid/widget/ImageView$ScaleType;
    invoke-virtual { v7, v4 }, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V
  .line 210
    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;
    move/from16 v0, v21
    move/from16 v1, v21
    invoke-direct { v4, v0, v1 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
  .line 211
    move-object/from16 v0, p0
    iget-object v11, v0, Lcom/techno/technoui/l51/L51Card;->ctx:Landroid/content/Context;
    const/high16 v23, 0x41400000
    move/from16 v0, v23
    invoke-static { v11, v0 }, Lcom/techno/technoui/l51/L51Res;->dp(Landroid/content/Context;F)I
    move-result v11
    move-object/from16 v0, p0
    iget-object v0, v0, Lcom/techno/technoui/l51/L51Card;->ctx:Landroid/content/Context;
    move-object/from16 v23, v0
    const/high16 v24, 0x41400000
    invoke-static/range { v23 .. v24 }, Lcom/techno/technoui/l51/L51Res;->dp(Landroid/content/Context;F)I
    move-result v23
    move-object/from16 v0, p0
    iget-object v0, v0, Lcom/techno/technoui/l51/L51Card;->ctx:Landroid/content/Context;
    move-object/from16 v24, v0
    const/high16 v25, 0x41400000
    invoke-static/range { v24 .. v25 }, Lcom/techno/technoui/l51/L51Res;->dp(Landroid/content/Context;F)I
    move-result v24
    move-object/from16 v0, p0
    iget-object v0, v0, Lcom/techno/technoui/l51/L51Card;->ctx:Landroid/content/Context;
    move-object/from16 v25, v0
    const/high16 v26, 0x41400000
    invoke-static/range { v25 .. v26 }, Lcom/techno/technoui/l51/L51Res;->dp(Landroid/content/Context;F)I
    move-result v25
    move/from16 v0, v23
    move/from16 v1, v24
    move/from16 v2, v25
    invoke-virtual { v4, v11, v0, v1, v2 }, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V
  .line 212
    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;
    const/4 v11, -1
    const/16 v23, -1
    move/from16 v0, v23
    invoke-direct { v4, v11, v0 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    move-object/from16 v0, v22
    invoke-virtual { v0, v7, v4 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 213
    invoke-virtual { v7 }, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v4
    check-cast v4, Landroid/widget/FrameLayout$LayoutParams;
    move-object/from16 v0, p0
    iget-object v11, v0, Lcom/techno/technoui/l51/L51Card;->ctx:Landroid/content/Context;
    const/high16 v23, 0x41400000
    move/from16 v0, v23
    invoke-static { v11, v0 }, Lcom/techno/technoui/l51/L51Res;->dp(Landroid/content/Context;F)I
    move-result v11
    move-object/from16 v0, p0
    iget-object v0, v0, Lcom/techno/technoui/l51/L51Card;->ctx:Landroid/content/Context;
    move-object/from16 v23, v0
    const/high16 v24, 0x41400000
    invoke-static/range { v23 .. v24 }, Lcom/techno/technoui/l51/L51Res;->dp(Landroid/content/Context;F)I
    move-result v23
    move-object/from16 v0, p0
    iget-object v0, v0, Lcom/techno/technoui/l51/L51Card;->ctx:Landroid/content/Context;
    move-object/from16 v24, v0
    const/high16 v25, 0x41400000
    invoke-static/range { v24 .. v25 }, Lcom/techno/technoui/l51/L51Res;->dp(Landroid/content/Context;F)I
    move-result v24
    move-object/from16 v0, p0
    iget-object v0, v0, Lcom/techno/technoui/l51/L51Card;->ctx:Landroid/content/Context;
    move-object/from16 v25, v0
    const/high16 v26, 0x41400000
    invoke-static/range { v25 .. v26 }, Lcom/techno/technoui/l51/L51Res;->dp(Landroid/content/Context;F)I
    move-result v25
    move/from16 v0, v23
    move/from16 v1, v24
    move/from16 v2, v25
    invoke-virtual { v4, v11, v0, v1, v2 }, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V
  .line 214
    const/4 v4, 0
  :L18
  .line 216
    invoke-virtual { v15 }, Landroid/app/Notification;->getLargeIcon()Landroid/graphics/drawable/Icon;
    move-result-object v11
  .line 217
    if-eqz v11, :L20
  .line 218
    move-object/from16 v0, p0
    iget-object v0, v0, Lcom/techno/technoui/l51/L51Card;->ctx:Landroid/content/Context;
    move-object/from16 v23, v0
    move-object/from16 v0, v23
    invoke-virtual { v11, v0 }, Landroid/graphics/drawable/Icon;->loadDrawable(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;
  :L19
    move-result-object v4
  :L20
  .line 223
    invoke-virtual/range { p0 .. p0 }, Lcom/techno/technoui/l51/L51Card;->smallIconDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object v11
  .line 224
    if-eqz v4, :L51
  .line 225
    invoke-virtual { v7, v4 }, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
  .line 226
    new-instance v7, Landroid/widget/ImageView;
    move-object/from16 v0, p0
    iget-object v4, v0, Lcom/techno/technoui/l51/L51Card;->ctx:Landroid/content/Context;
    invoke-direct { v7, v4 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
  .line 227
    sget-object v4, Landroid/widget/ImageView$ScaleType;->CENTER_INSIDE:Landroid/widget/ImageView$ScaleType;
    invoke-virtual { v7, v4 }, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V
  .line 228
    move-object/from16 v0, p0
    iget-object v4, v0, Lcom/techno/technoui/l51/L51Card;->ctx:Landroid/content/Context;
    const/high16 v23, 0x40400000
    move/from16 v0, v23
    invoke-static { v4, v0 }, Lcom/techno/technoui/l51/L51Res;->dp(Landroid/content/Context;F)I
    move-result v4
  .line 229
    invoke-virtual { v7, v4, v4, v4, v4 }, Landroid/widget/ImageView;->setPadding(IIII)V
  .line 230
    new-instance v23, Landroid/graphics/drawable/GradientDrawable;
    invoke-direct/range { v23 .. v23 }, Landroid/graphics/drawable/GradientDrawable;-><init>()V
  .line 231
    const/4 v4, 1
    move-object/from16 v0, v23
    invoke-virtual { v0, v4 }, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V
  .line 232
    iget v4, v15, Landroid/app/Notification;->color:I
    if-eqz v4, :L50
    iget v4, v15, Landroid/app/Notification;->color:I
  :L21
    move-object/from16 v0, v23
    invoke-virtual { v0, v4 }, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V
  .line 233
    move-object/from16 v0, v23
    invoke-virtual { v7, v0 }, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V
  .line 234
    if-eqz v11, :L22
  .line 235
    invoke-virtual { v11 }, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;
    move-result-object v4
    const/16 v23, -1
    sget-object v24, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;
    move/from16 v0, v23
    move-object/from16 v1, v24
    invoke-virtual { v4, v0, v1 }, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V
  .line 236
    invoke-virtual { v7, v11 }, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
  :L22
  .line 238
    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;
    move-object/from16 v0, p0
    iget-object v11, v0, Lcom/techno/technoui/l51/L51Card;->ctx:Landroid/content/Context;
    const/high16 v23, 0x41800000
    move/from16 v0, v23
    invoke-static { v11, v0 }, Lcom/techno/technoui/l51/L51Res;->dp(Landroid/content/Context;F)I
    move-result v11
    move-object/from16 v0, p0
    iget-object v0, v0, Lcom/techno/technoui/l51/L51Card;->ctx:Landroid/content/Context;
    move-object/from16 v23, v0
    const/high16 v24, 0x41800000
    invoke-static/range { v23 .. v24 }, Lcom/techno/technoui/l51/L51Res;->dp(Landroid/content/Context;F)I
    move-result v23
    const v24, 8388693
    move/from16 v0, v23
    move/from16 v1, v24
    invoke-direct { v4, v11, v0, v1 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V
  .line 239
    move-object/from16 v0, p0
    iget-object v11, v0, Lcom/techno/technoui/l51/L51Card;->ctx:Landroid/content/Context;
    const/high16 v23, 0x41000000
    move/from16 v0, v23
    invoke-static { v11, v0 }, Lcom/techno/technoui/l51/L51Res;->dp(Landroid/content/Context;F)I
    move-result v11
    invoke-virtual { v4, v11 }, Landroid/widget/FrameLayout$LayoutParams;->setMarginEnd(I)V
  .line 240
    move-object/from16 v0, p0
    iget-object v11, v0, Lcom/techno/technoui/l51/L51Card;->ctx:Landroid/content/Context;
    const/high16 v23, 0x41000000
    move/from16 v0, v23
    invoke-static { v11, v0 }, Lcom/techno/technoui/l51/L51Res;->dp(Landroid/content/Context;F)I
    move-result v11
    iput v11, v4, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I
  .line 241
    move-object/from16 v0, v22
    invoke-virtual { v0, v7, v4 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  :L23
  .line 256
    new-instance v23, Landroid/widget/LinearLayout;
    move-object/from16 v0, p0
    iget-object v4, v0, Lcom/techno/technoui/l51/L51Card;->ctx:Landroid/content/Context;
    move-object/from16 v0, v23
    invoke-direct { v0, v4 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
  .line 257
    const/4 v4, 1
    move-object/from16 v0, v23
    invoke-virtual { v0, v4 }, Landroid/widget/LinearLayout;->setOrientation(I)V
  .line 258
    move-object/from16 v0, v23
    move/from16 v1, v21
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->setMinimumHeight(I)V
  .line 259
    if-eqz v13, :L24
    if-nez v8, :L25
  :L24
    if-nez v13, :L54
    if-eqz v6, :L54
  :L25
    const/4 v4, 1
  :L26
  .line 260
    if-nez v8, :L27
    if-nez v10, :L27
    if-lez v20, :L55
  :L27
    const/4 v11, 1
  :L28
  .line 261
    if-eqz v4, :L56
    if-eqz v11, :L56
    const/4 v4, 1
  :L29
  .line 263
    new-instance v24, Landroid/widget/LinearLayout;
    move-object/from16 v0, p0
    iget-object v7, v0, Lcom/techno/technoui/l51/L51Card;->ctx:Landroid/content/Context;
    move-object/from16 v0, v24
    invoke-direct { v0, v7 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
  .line 264
    const/16 v25, 0
    move-object/from16 v0, p0
    iget-object v0, v0, Lcom/techno/technoui/l51/L51Card;->ctx:Landroid/content/Context;
    move-object/from16 v26, v0
    if-eqz v4, :L57
    const/high16 v7, 0x40800000
  :L30
    move-object/from16 v0, v26
    invoke-static { v0, v7 }, Lcom/techno/technoui/l51/L51Res;->dp(Landroid/content/Context;F)I
    move-result v7
    const/16 v26, 0
    const/16 v27, 0
    move-object/from16 v0, v24
    move/from16 v1, v25
    move/from16 v2, v26
    move/from16 v3, v27
    invoke-virtual { v0, v1, v7, v2, v3 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 265
    const/4 v7, 0
    move-object/from16 v0, p0
    iget-object v0, v0, Lcom/techno/technoui/l51/L51Card;->ctx:Landroid/content/Context;
    move-object/from16 v25, v0
    if-eqz v4, :L58
    const/high16 v4, 0x40800000
  :L31
    move-object/from16 v0, v25
    invoke-static { v0, v4 }, Lcom/techno/technoui/l51/L51Res;->dp(Landroid/content/Context;F)I
    move-result v4
    const/16 v25, 0
    const/16 v26, 0
    move-object/from16 v0, v24
    move/from16 v1, v25
    move/from16 v2, v26
    invoke-virtual { v0, v7, v4, v1, v2 }, Landroid/widget/LinearLayout;->setPaddingRelative(IIII)V
  .line 266
    const/high16 v4, 0x41800000
    const/high16 v7, 0xde000000
    const/16 v25, 1
    move-object/from16 v0, p0
    move/from16 v1, v25
    invoke-virtual { v0, v4, v7, v1 }, Lcom/techno/technoui/l51/L51Card;->tv(FIZ)Landroid/widget/TextView;
    move-result-object v4
  .line 267
    invoke-virtual { v4, v5 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 268
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v7, 0
    const/16 v25, -2
    const/high16 v26, 0x3f800000
    move/from16 v0, v25
    move/from16 v1, v26
    invoke-direct { v5, v7, v0, v1 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
    move-object/from16 v0, v24
    invoke-virtual { v0, v4, v5 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 269
    iget-wide v4, v15, Landroid/app/Notification;->when:J
    const-wide/16 v26, 0
    cmp-long v4, v4, v26
    if-eqz v4, :L32
    const-string v4, "android.showWhen"
    const/4 v5, 1
    move-object/from16 v0, v16
    invoke-virtual { v0, v4, v5 }, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z
    move-result v4
    if-eqz v4, :L32
  .line 270
    const/high16 v4, 0x41400000
    const/high16 v5, 0x8a000000
    const/4 v7, 1
    move-object/from16 v0, p0
    invoke-virtual { v0, v4, v5, v7 }, Lcom/techno/technoui/l51/L51Card;->tv(FIZ)Landroid/widget/TextView;
    move-result-object v4
  .line 271
    move-object/from16 v0, p0
    iget-object v5, v0, Lcom/techno/technoui/l51/L51Card;->ctx:Landroid/content/Context;
    const/high16 v7, 0x41000000
    invoke-static { v5, v7 }, Lcom/techno/technoui/l51/L51Res;->dp(Landroid/content/Context;F)I
    move-result v5
    const/4 v7, 0
    const/16 v25, 0
    const/16 v26, 0
    move/from16 v0, v25
    move/from16 v1, v26
    invoke-virtual { v4, v5, v7, v0, v1 }, Landroid/widget/TextView;->setPaddingRelative(IIII)V
  .line 272
    const/16 v5, 17
    invoke-virtual { v4, v5 }, Landroid/widget/TextView;->setGravity(I)V
  .line 273
    iget-wide v0, v15, Landroid/app/Notification;->when:J
    move-wide/from16 v26, v0
    move-object/from16 v0, p0
    move-wide/from16 v1, v26
    invoke-virtual { v0, v1, v2 }, Lcom/techno/technoui/l51/L51Card;->formatTime(J)Ljava/lang/CharSequence;
    move-result-object v5
    invoke-virtual { v4, v5 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 274
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v7, -2
    const/16 v25, -2
    move/from16 v0, v25
    invoke-direct { v5, v7, v0 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    move-object/from16 v0, v24
    invoke-virtual { v0, v4, v5 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  :L32
  .line 276
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v5, -1
    const/4 v7, -2
    invoke-direct { v4, v5, v7 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
  .line 277
    move-object/from16 v0, p0
    iget-object v5, v0, Lcom/techno/technoui/l51/L51Card;->ctx:Landroid/content/Context;
    const/high16 v7, 0x41000000
    invoke-static { v5, v7 }, Lcom/techno/technoui/l51/L51Res;->dp(Landroid/content/Context;F)I
    move-result v5
    invoke-virtual { v4, v5 }, Landroid/widget/LinearLayout$LayoutParams;->setMarginEnd(I)V
  .line 278
    move-object/from16 v0, v23
    move-object/from16 v1, v24
    invoke-virtual { v0, v1, v4 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 280
    if-eqz v13, :L59
    if-eqz v8, :L59
  .line 281
    const/high16 v4, 0x41400000
    const/high16 v5, 0x8a000000
    const/4 v6, 1
    move-object/from16 v0, p0
    invoke-virtual { v0, v4, v5, v6 }, Lcom/techno/technoui/l51/L51Card;->tv(FIZ)Landroid/widget/TextView;
    move-result-object v4
  .line 282
    invoke-virtual { v4, v8 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 283
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v6, -1
    const/4 v7, -2
    invoke-direct { v5, v6, v7 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
  .line 284
    move-object/from16 v0, p0
    iget-object v6, v0, Lcom/techno/technoui/l51/L51Card;->ctx:Landroid/content/Context;
    const/high16 v7, 0x41000000
    invoke-static { v6, v7 }, Lcom/techno/technoui/l51/L51Res;->dp(Landroid/content/Context;F)I
    move-result v6
    invoke-virtual { v5, v6 }, Landroid/widget/LinearLayout$LayoutParams;->setMarginEnd(I)V
  .line 285
    move-object/from16 v0, p0
    iget-object v6, v0, Lcom/techno/technoui/l51/L51Card;->ctx:Landroid/content/Context;
    const/high16 v7, 0x3f800000
    invoke-static { v6, v7 }, Lcom/techno/technoui/l51/L51Res;->dp(Landroid/content/Context;F)I
    move-result v6
    neg-int v6, v6
    iput v6, v5, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I
  .line 286
    move-object/from16 v0, p0
    iget-object v6, v0, Lcom/techno/technoui/l51/L51Card;->ctx:Landroid/content/Context;
    const/high16 v7, 0x3f800000
    invoke-static { v6, v7 }, Lcom/techno/technoui/l51/L51Res;->dp(Landroid/content/Context;F)I
    move-result v6
    neg-int v6, v6
    iput v6, v5, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I
  .line 287
    move-object/from16 v0, v23
    invoke-virtual { v0, v4, v5 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  :L33
  .line 302
    if-eqz v13, :L62
    move-object v4, v13
  :L34
  .line 303
    if-eqz p1, :L63
    if-eqz v17, :L63
  .line 304
    const-string v4, "android.bigText"
    move-object/from16 v0, v16
    invoke-virtual { v0, v4 }, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;)Ljava/lang/CharSequence;
    move-result-object v4
  .line 305
    if-nez v4, :L35
    move-object v4, v8
  :L35
  .line 308
    const/high16 v5, 0x41600000
    const/high16 v6, 0x8a000000
    const/4 v7, 0
    move-object/from16 v0, p0
    invoke-virtual { v0, v5, v6, v7 }, Lcom/techno/technoui/l51/L51Card;->tv(FIZ)Landroid/widget/TextView;
    move-result-object v5
  .line 309
    invoke-virtual { v5, v4 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 310
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v6, -1
    const/4 v7, -2
    invoke-direct { v4, v6, v7 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
  .line 311
    move-object/from16 v0, p0
    iget-object v6, v0, Lcom/techno/technoui/l51/L51Card;->ctx:Landroid/content/Context;
    const/high16 v7, 0x41000000
    invoke-static { v6, v7 }, Lcom/techno/technoui/l51/L51Res;->dp(Landroid/content/Context;F)I
    move-result v6
    invoke-virtual { v4, v6 }, Landroid/widget/LinearLayout$LayoutParams;->setMarginEnd(I)V
  .line 312
    move-object/from16 v0, p0
    iget-object v6, v0, Lcom/techno/technoui/l51/L51Card;->ctx:Landroid/content/Context;
    const/high16 v7, 0x41200000
    invoke-static { v6, v7 }, Lcom/techno/technoui/l51/L51Res;->dp(Landroid/content/Context;F)I
    move-result v6
    iput v6, v4, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I
  .line 313
    move-object/from16 v0, v23
    invoke-virtual { v0, v5, v4 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    move-object v4, v12
  :L36
  .line 330
    if-eqz p1, :L37
    if-nez v17, :L69
    if-nez v18, :L69
    if-nez v19, :L69
  :L37
    move v5, v11
  :L38
  .line 331
    if-eqz v5, :L44
    if-eqz v13, :L39
    if-eqz v8, :L39
    if-nez p1, :L39
  :L39
  .line 332
    new-instance v5, Landroid/widget/LinearLayout;
    move-object/from16 v0, p0
    iget-object v6, v0, Lcom/techno/technoui/l51/L51Card;->ctx:Landroid/content/Context;
    invoke-direct { v5, v6 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
  .line 333
    const/16 v6, 16
    invoke-virtual { v5, v6 }, Landroid/widget/LinearLayout;->setGravity(I)V
  .line 334
    const/high16 v6, 0x41600000
    const/high16 v7, 0x8a000000
    const/4 v11, 1
    move-object/from16 v0, p0
    invoke-virtual { v0, v6, v7, v11 }, Lcom/techno/technoui/l51/L51Card;->tv(FIZ)Landroid/widget/TextView;
    move-result-object v6
  .line 335
    if-eqz v4, :L40
    move-object v8, v4
  :L40
    invoke-virtual { v6, v8 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 336
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v7, 0
    const/4 v8, -2
    const/high16 v11, 0x3f800000
    invoke-direct { v4, v7, v8, v11 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
    invoke-virtual { v5, v6, v4 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 337
    if-eqz v10, :L72
    move-object v4, v10
  :L41
  .line 338
    if-eqz v4, :L42
  .line 339
    const/high16 v6, 0x41400000
    const/high16 v7, 0x8a000000
    const/4 v8, 1
    move-object/from16 v0, p0
    invoke-virtual { v0, v6, v7, v8 }, Lcom/techno/technoui/l51/L51Card;->tv(FIZ)Landroid/widget/TextView;
    move-result-object v6
  .line 340
    const/16 v7, 17
    invoke-virtual { v6, v7 }, Landroid/widget/TextView;->setGravity(I)V
  .line 341
    move-object/from16 v0, p0
    iget-object v7, v0, Lcom/techno/technoui/l51/L51Card;->ctx:Landroid/content/Context;
    const/high16 v8, 0x41000000
    invoke-static { v7, v8 }, Lcom/techno/technoui/l51/L51Res;->dp(Landroid/content/Context;F)I
    move-result v7
    const/4 v8, 0
    const/4 v10, 0
    const/4 v11, 0
    invoke-virtual { v6, v7, v8, v10, v11 }, Landroid/widget/TextView;->setPaddingRelative(IIII)V
  .line 342
    invoke-virtual { v6, v4 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 343
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v7, -2
    const/4 v8, -2
    invoke-direct { v4, v7, v8 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v5, v6, v4 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  :L42
  .line 345
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v6, -1
    const/4 v7, -2
    invoke-direct { v4, v6, v7 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
  .line 346
    move-object/from16 v0, p0
    iget-object v6, v0, Lcom/techno/technoui/l51/L51Card;->ctx:Landroid/content/Context;
    const/high16 v7, 0x41000000
    invoke-static { v6, v7 }, Lcom/techno/technoui/l51/L51Res;->dp(Landroid/content/Context;F)I
    move-result v6
    invoke-virtual { v4, v6 }, Landroid/widget/LinearLayout$LayoutParams;->setMarginEnd(I)V
  .line 347
    if-eqz p1, :L43
    if-eqz v17, :L43
  .line 348
    move-object/from16 v0, p0
    iget-object v6, v0, Lcom/techno/technoui/l51/L51Card;->ctx:Landroid/content/Context;
    const/high16 v7, 0x41000000
    invoke-static { v6, v7 }, Lcom/techno/technoui/l51/L51Res;->dp(Landroid/content/Context;F)I
    move-result v6
    iput v6, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I
  .line 349
    move-object/from16 v0, p0
    iget-object v6, v0, Lcom/techno/technoui/l51/L51Card;->ctx:Landroid/content/Context;
    const/high16 v7, 0x41200000
    invoke-static { v6, v7 }, Lcom/techno/technoui/l51/L51Res;->dp(Landroid/content/Context;F)I
    move-result v6
    iput v6, v4, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I
  :L43
  .line 351
    move-object/from16 v0, v23
    invoke-virtual { v0, v5, v4 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  :L44
  .line 354
    if-eqz p1, :L77
    if-eqz v14, :L77
  .line 355
    new-instance v4, Landroid/view/View;
    move-object/from16 v0, p0
    iget-object v5, v0, Lcom/techno/technoui/l51/L51Card;->ctx:Landroid/content/Context;
    invoke-direct { v4, v5 }, Landroid/view/View;-><init>(Landroid/content/Context;)V
  .line 356
    const/high16 v5, 0x29000000
    invoke-virtual { v4, v5 }, Landroid/view/View;->setBackgroundColor(I)V
  .line 357
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v6, -1
    move-object/from16 v0, p0
    iget-object v7, v0, Lcom/techno/technoui/l51/L51Card;->ctx:Landroid/content/Context;
    const/high16 v8, 0x3f800000
    invoke-static { v7, v8 }, Lcom/techno/technoui/l51/L51Res;->dp(Landroid/content/Context;F)I
    move-result v7
    invoke-direct { v5, v6, v7 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
  .line 358
    move-object/from16 v0, p0
    iget-object v6, v0, Lcom/techno/technoui/l51/L51Card;->ctx:Landroid/content/Context;
    const/high16 v7, 0x41200000
    invoke-static { v6, v7 }, Lcom/techno/technoui/l51/L51Res;->dp(Landroid/content/Context;F)I
    move-result v6
    iput v6, v5, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I
  .line 359
    move-object/from16 v0, v23
    invoke-virtual { v0, v4, v5 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 360
    new-instance v6, Landroid/widget/LinearLayout;
    move-object/from16 v0, p0
    iget-object v4, v0, Lcom/techno/technoui/l51/L51Card;->ctx:Landroid/content/Context;
    invoke-direct { v6, v4 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
  .line 361
    const/4 v4, 3
    iget-object v5, v15, Landroid/app/Notification;->actions:[Landroid/app/Notification$Action;
    array-length v5, v5
    invoke-static { v4, v5 }, Ljava/lang/Math;->min(II)I
    move-result v7
  .line 362
    const/4 v4, 0
    move v5, v4
  :L45
    if-ge v5, v7, :L76
  .line 363
    iget-object v4, v15, Landroid/app/Notification;->actions:[Landroid/app/Notification$Action;
    aget-object v8, v4, v5
  .line 364
    const/high16 v4, 0x41500000
    const/high16 v10, 0x8a000000
    const/4 v11, 1
    move-object/from16 v0, p0
    invoke-virtual { v0, v4, v10, v11 }, Lcom/techno/technoui/l51/L51Card;->tv(FIZ)Landroid/widget/TextView;
    move-result-object v10
  .line 365
    iget-object v4, v8, Landroid/app/Notification$Action;->title:Ljava/lang/CharSequence;
    invoke-virtual { v10, v4 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 366
    const v4, 8388627
    invoke-virtual { v10, v4 }, Landroid/widget/TextView;->setGravity(I)V
  .line 367
    move-object/from16 v0, p0
    iget-object v4, v0, Lcom/techno/technoui/l51/L51Card;->ctx:Landroid/content/Context;
    const/high16 v11, 0x41000000
    invoke-static { v4, v11 }, Lcom/techno/technoui/l51/L51Res;->dp(Landroid/content/Context;F)I
    move-result v4
    const/4 v11, 0
    const/4 v12, 0
    const/4 v13, 0
    invoke-virtual { v10, v4, v11, v12, v13 }, Landroid/widget/TextView;->setPaddingRelative(IIII)V
  .line 368
    new-instance v4, Landroid/graphics/drawable/RippleDrawable;
    const/high16 v11, 0x1f000000
    invoke-static { v11 }, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;
    move-result-object v11
    const/4 v12, 0
    new-instance v13, Landroid/graphics/drawable/ColorDrawable;
    const/16 v17, -1
    move/from16 v0, v17
    invoke-direct { v13, v0 }, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V
    invoke-direct { v4, v11, v12, v13 }, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V
    invoke-virtual { v10, v4 }, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V
  .line 369
    const/4 v4, 1
    invoke-virtual { v10, v4 }, Landroid/widget/TextView;->setClickable(Z)V
  :L46
  .line 371
    invoke-virtual { v8 }, Landroid/app/Notification$Action;->getIcon()Landroid/graphics/drawable/Icon;
    move-result-object v4
  .line 372
    if-nez v4, :L74
    const/4 v4, 0
  :L47
  .line 373
    if-eqz v4, :L48
  .line 374
    invoke-virtual { v4 }, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;
    move-result-object v11
    const/high16 v12, 0x8a000000
    sget-object v13, Landroid/graphics/PorterDuff$Mode;->MULTIPLY:Landroid/graphics/PorterDuff$Mode;
    invoke-virtual { v11, v12, v13 }, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V
  .line 375
    const/4 v11, 0
    const/4 v12, 0
    move-object/from16 v0, p0
    iget-object v13, v0, Lcom/techno/technoui/l51/L51Card;->ctx:Landroid/content/Context;
    const/high16 v17, 0x41c00000
    move/from16 v0, v17
    invoke-static { v13, v0 }, Lcom/techno/technoui/l51/L51Res;->dp(Landroid/content/Context;F)I
    move-result v13
    move-object/from16 v0, p0
    iget-object v0, v0, Lcom/techno/technoui/l51/L51Card;->ctx:Landroid/content/Context;
    move-object/from16 v17, v0
    const/high16 v18, 0x41c00000
    invoke-static/range { v17 .. v18 }, Lcom/techno/technoui/l51/L51Res;->dp(Landroid/content/Context;F)I
    move-result v17
    move/from16 v0, v17
    invoke-virtual { v4, v11, v12, v13, v0 }, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V
  .line 376
    const/4 v11, 0
    const/4 v12, 0
    const/4 v13, 0
    invoke-virtual { v10, v4, v11, v12, v13 }, Landroid/widget/TextView;->setCompoundDrawablesRelative(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V
  .line 377
    move-object/from16 v0, p0
    iget-object v4, v0, Lcom/techno/technoui/l51/L51Card;->ctx:Landroid/content/Context;
    const/high16 v11, 0x41000000
    invoke-static { v4, v11 }, Lcom/techno/technoui/l51/L51Res;->dp(Landroid/content/Context;F)I
    move-result v4
    invoke-virtual { v10, v4 }, Landroid/widget/TextView;->setCompoundDrawablePadding(I)V
  :L48
  .line 382
    new-instance v4, Lcom/techno/technoui/l51/L51Card$2;
    move-object/from16 v0, p0
    invoke-direct { v4, v0, v8 }, Lcom/techno/technoui/l51/L51Card$2;-><init>(Lcom/techno/technoui/l51/L51Card;Landroid/app/Notification$Action;)V
    invoke-virtual { v10, v4 }, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 388
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v8, 0
    move-object/from16 v0, p0
    iget-object v11, v0, Lcom/techno/technoui/l51/L51Card;->ctx:Landroid/content/Context;
    const/high16 v12, 0x42400000
    invoke-static { v11, v12 }, Lcom/techno/technoui/l51/L51Res;->dp(Landroid/content/Context;F)I
    move-result v11
    const/high16 v12, 0x3f800000
    invoke-direct { v4, v8, v11, v12 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
    invoke-virtual { v6, v10, v4 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 362
    add-int/lit8 v4, v5, 1
    move v5, v4
    goto/16 :L45
  :L49
  .line 201
    const/4 v4, 0
    move v6, v4
    goto/16 :L17
  :L50
  .line 232
    const v4, -6381922
    goto/16 :L21
  :L51
  .line 243
    new-instance v23, Landroid/graphics/drawable/GradientDrawable;
    invoke-direct/range { v23 .. v23 }, Landroid/graphics/drawable/GradientDrawable;-><init>()V
  .line 244
    const/4 v4, 1
    move-object/from16 v0, v23
    invoke-virtual { v0, v4 }, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V
  .line 245
    iget v4, v15, Landroid/app/Notification;->color:I
    if-eqz v4, :L53
    iget v4, v15, Landroid/app/Notification;->color:I
  :L52
    move-object/from16 v0, v23
    invoke-virtual { v0, v4 }, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V
  .line 246
    move-object/from16 v0, v23
    invoke-virtual { v7, v0 }, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V
  .line 247
    move-object/from16 v0, p0
    iget-object v4, v0, Lcom/techno/technoui/l51/L51Card;->ctx:Landroid/content/Context;
    const/high16 v23, 0x41300000
    move/from16 v0, v23
    invoke-static { v4, v0 }, Lcom/techno/technoui/l51/L51Res;->dp(Landroid/content/Context;F)I
    move-result v4
  .line 248
    invoke-virtual { v7, v4, v4, v4, v4 }, Landroid/widget/ImageView;->setPadding(IIII)V
  .line 249
    if-eqz v11, :L23
  .line 250
    invoke-virtual { v11 }, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;
    move-result-object v4
    const/16 v23, -1
    sget-object v24, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;
    move/from16 v0, v23
    move-object/from16 v1, v24
    invoke-virtual { v4, v0, v1 }, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V
  .line 251
    invoke-virtual { v7, v11 }, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
    goto/16 :L23
  :L53
  .line 245
    const v4, -6381922
    goto :L52
  :L54
  .line 259
    const/4 v4, 0
    goto/16 :L26
  :L55
  .line 260
    const/4 v11, 0
    goto/16 :L28
  :L56
  .line 261
    const/4 v4, 0
    goto/16 :L29
  :L57
  .line 264
    const/high16 v7, 0x41200000
    goto/16 :L30
  :L58
  .line 265
    const/high16 v4, 0x41200000
    goto/16 :L31
  :L59
  .line 288
    if-nez v13, :L33
    if-eqz v6, :L33
  .line 289
    new-instance v5, Landroid/widget/ProgressBar;
    move-object/from16 v0, p0
    iget-object v4, v0, Lcom/techno/technoui/l51/L51Card;->ctx:Landroid/content/Context;
    const/4 v6, 0
    const v7, 16842872
    invoke-direct { v5, v4, v6, v7 }, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .line 290
    const-string v4, "android.progressMax"
    const/4 v6, 0
    move-object/from16 v0, v16
    invoke-virtual { v0, v4, v6 }, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I
    move-result v4
    invoke-virtual { v5, v4 }, Landroid/widget/ProgressBar;->setMax(I)V
  .line 291
    const-string v4, "android.progress"
    const/4 v6, 0
    move-object/from16 v0, v16
    invoke-virtual { v0, v4, v6 }, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I
    move-result v4
    invoke-virtual { v5, v4 }, Landroid/widget/ProgressBar;->setProgress(I)V
  .line 292
    const-string v4, "android.progressIndeterminate"
    const/4 v6, 0
    move-object/from16 v0, v16
    invoke-virtual { v0, v4, v6 }, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z
    move-result v4
    invoke-virtual { v5, v4 }, Landroid/widget/ProgressBar;->setIndeterminate(Z)V
  .line 293
    const/high16 v4, 0x8a000000
    invoke-static { v4 }, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;
    move-result-object v4
    invoke-virtual { v5, v4 }, Landroid/widget/ProgressBar;->setProgressBackgroundTintList(Landroid/content/res/ColorStateList;)V
  .line 294
    iget v4, v15, Landroid/app/Notification;->color:I
    if-eqz v4, :L61
    iget v4, v15, Landroid/app/Notification;->color:I
  :L60
  .line 295
    invoke-static { v4 }, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;
    move-result-object v6
    invoke-virtual { v5, v6 }, Landroid/widget/ProgressBar;->setProgressTintList(Landroid/content/res/ColorStateList;)V
  .line 296
    invoke-static { v4 }, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;
    move-result-object v4
    invoke-virtual { v5, v4 }, Landroid/widget/ProgressBar;->setIndeterminateTintList(Landroid/content/res/ColorStateList;)V
  .line 297
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v6, -1
    move-object/from16 v0, p0
    iget-object v7, v0, Lcom/techno/technoui/l51/L51Card;->ctx:Landroid/content/Context;
    const/high16 v24, 0x41700000
    move/from16 v0, v24
    invoke-static { v7, v0 }, Lcom/techno/technoui/l51/L51Res;->dp(Landroid/content/Context;F)I
    move-result v7
    invoke-direct { v4, v6, v7 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
  .line 298
    move-object/from16 v0, p0
    iget-object v6, v0, Lcom/techno/technoui/l51/L51Card;->ctx:Landroid/content/Context;
    const/high16 v7, 0x41000000
    invoke-static { v6, v7 }, Lcom/techno/technoui/l51/L51Res;->dp(Landroid/content/Context;F)I
    move-result v6
    invoke-virtual { v4, v6 }, Landroid/widget/LinearLayout$LayoutParams;->setMarginEnd(I)V
  .line 299
    move-object/from16 v0, v23
    invoke-virtual { v0, v5, v4 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    goto/16 :L33
  :L61
  .line 294
    const v4, -16738680
    goto :L60
  :L62
    move-object v4, v8
  .line 302
    goto/16 :L34
  :L63
  .line 315
    if-eqz p1, :L68
    if-eqz v18, :L68
  .line 316
    const-string v4, "android.textLines"
    move-object/from16 v0, v16
    invoke-virtual { v0, v4 }, Landroid/os/Bundle;->getCharSequenceArray(Ljava/lang/String;)[Ljava/lang/CharSequence;
    move-result-object v6
  .line 317
    if-nez v6, :L66
    const/4 v4, 0
  :L64
  .line 318
    const/4 v5, 0
  :L65
    if-ge v5, v4, :L67
  .line 319
    const/high16 v7, 0x41600000
    const/high16 v24, 0x8a000000
    const/16 v25, 1
    move-object/from16 v0, p0
    move/from16 v1, v24
    move/from16 v2, v25
    invoke-virtual { v0, v7, v1, v2 }, Lcom/techno/technoui/l51/L51Card;->tv(FIZ)Landroid/widget/TextView;
    move-result-object v7
  .line 320
    aget-object v24, v6, v5
    move-object/from16 v0, v24
    invoke-virtual { v7, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 321
    new-instance v24, Landroid/widget/LinearLayout$LayoutParams;
    const/16 v25, -1
    const/16 v26, -2
    invoke-direct/range { v24 .. v26 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
  .line 322
    move-object/from16 v0, p0
    iget-object v0, v0, Lcom/techno/technoui/l51/L51Card;->ctx:Landroid/content/Context;
    move-object/from16 v25, v0
    const/high16 v26, 0x41000000
    invoke-static/range { v25 .. v26 }, Lcom/techno/technoui/l51/L51Res;->dp(Landroid/content/Context;F)I
    move-result v25
    invoke-virtual/range { v24 .. v25 }, Landroid/widget/LinearLayout$LayoutParams;->setMarginEnd(I)V
  .line 323
    move-object/from16 v0, v23
    move-object/from16 v1, v24
    invoke-virtual { v0, v7, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 318
    add-int/lit8 v5, v5, 1
    goto :L65
  :L66
  .line 317
    const/4 v4, 5
    array-length v5, v6
    invoke-static { v4, v5 }, Ljava/lang/Math;->min(II)I
    move-result v4
    goto :L64
  :L67
    move-object v4, v12
  .line 326
    goto/16 :L36
  :L68
    if-eqz p1, :L36
    if-eqz v19, :L36
    move-object v4, v12
  .line 327
    goto/16 :L36
  :L69
  .line 330
    if-nez v4, :L70
    if-nez v10, :L70
    if-lez v20, :L71
  :L70
    const/4 v5, 1
    goto/16 :L38
  :L71
    const/4 v5, 0
    goto/16 :L38
  :L72
  .line 337
    if-lez v20, :L73
    invoke-static/range { v20 .. v20 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v4
    goto/16 :L41
  :L73
    const/4 v4, 0
    goto/16 :L41
  :L74
  .line 372
    invoke-virtual/range { p0 .. p0 }, Lcom/techno/technoui/l51/L51Card;->pkgContext()Landroid/content/Context;
    move-result-object v11
    invoke-virtual { v4, v11 }, Landroid/graphics/drawable/Icon;->loadDrawable(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;
  :L75
    move-result-object v4
    goto/16 :L47
  :L76
  .line 390
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v5, -1
    const/4 v7, -2
    invoke-direct { v4, v5, v7 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
  .line 391
    move-object/from16 v0, p0
    iget-object v5, v0, Lcom/techno/technoui/l51/L51Card;->ctx:Landroid/content/Context;
    const/high16 v7, 0x41000000
    invoke-static { v5, v7 }, Lcom/techno/technoui/l51/L51Res;->dp(Landroid/content/Context;F)I
    move-result v5
    neg-int v5, v5
    invoke-virtual { v4, v5 }, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V
  .line 392
    move-object/from16 v0, p0
    iget-object v5, v0, Lcom/techno/technoui/l51/L51Card;->ctx:Landroid/content/Context;
    const/high16 v7, 0x41000000
    invoke-static { v5, v7 }, Lcom/techno/technoui/l51/L51Res;->dp(Landroid/content/Context;F)I
    move-result v5
    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I
  .line 393
    move-object/from16 v0, v23
    invoke-virtual { v0, v6, v4 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  :L77
  .line 395
    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;
    const/4 v5, -1
    const/4 v6, -2
    const/16 v7, 48
    invoke-direct { v4, v5, v6, v7 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V
  .line 396
    move/from16 v0, v21
    invoke-virtual { v4, v0 }, Landroid/widget/FrameLayout$LayoutParams;->setMarginStart(I)V
  .line 397
    if-eqz p1, :L84
    if-eqz v19, :L84
  .line 398
    const/4 v5, 0
  :L78
  .line 400
    const-string v4, "android.picture"
    move-object/from16 v0, v16
    invoke-virtual { v0, v4 }, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;
    move-result-object v4
    check-cast v4, Landroid/graphics/Bitmap;
  :L79
  .line 404
    new-instance v5, Landroid/widget/FrameLayout;
    move-object/from16 v0, p0
    iget-object v6, v0, Lcom/techno/technoui/l51/L51Card;->ctx:Landroid/content/Context;
    invoke-direct { v5, v6 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
  .line 405
    new-instance v6, Landroid/widget/ImageView;
    move-object/from16 v0, p0
    iget-object v7, v0, Lcom/techno/technoui/l51/L51Card;->ctx:Landroid/content/Context;
    invoke-direct { v6, v7 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
  .line 406
    sget-object v7, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;
    invoke-virtual { v6, v7 }, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V
  .line 407
    invoke-virtual { v6, v4 }, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V
  .line 408
    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;
    const/4 v7, -1
    move-object/from16 v0, p0
    iget-object v8, v0, Lcom/techno/technoui/l51/L51Card;->ctx:Landroid/content/Context;
    const/high16 v9, 0x43400000
    invoke-static { v8, v9 }, Lcom/techno/technoui/l51/L51Res;->dp(Landroid/content/Context;F)I
    move-result v8
    const/16 v9, 80
    invoke-direct { v4, v7, v8, v9 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V
  .line 409
    move/from16 v0, v21
    iput v0, v4, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I
  .line 410
    invoke-virtual { v5, v6, v4 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 411
    new-instance v4, Landroid/view/View;
    move-object/from16 v0, p0
    iget-object v6, v0, Lcom/techno/technoui/l51/L51Card;->ctx:Landroid/content/Context;
    invoke-direct { v4, v6 }, Landroid/view/View;-><init>(Landroid/content/Context;)V
  .line 412
    new-instance v6, Landroid/graphics/drawable/GradientDrawable;
    sget-object v7, Landroid/graphics/drawable/GradientDrawable$Orientation;->TOP_BOTTOM:Landroid/graphics/drawable/GradientDrawable$Orientation;
    const/4 v8, 2
    new-array v8, v8, [I
    fill-array-data v8, :L89
    invoke-direct { v6, v7, v8 }, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V
  .line 413
    invoke-virtual { v4, v6 }, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V
  .line 414
    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;
    const/4 v7, -1
    move-object/from16 v0, p0
    iget-object v8, v0, Lcom/techno/technoui/l51/L51Card;->ctx:Landroid/content/Context;
    const/high16 v9, 0x40c00000
    invoke-static { v8, v9 }, Lcom/techno/technoui/l51/L51Res;->dp(Landroid/content/Context;F)I
    move-result v8
    invoke-direct { v6, v7, v8 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
  .line 415
    move/from16 v0, v21
    iput v0, v6, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I
  .line 416
    invoke-virtual { v5, v4, v6 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 417
    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;
    move/from16 v0, v21
    move/from16 v1, v21
    invoke-direct { v4, v0, v1 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    move-object/from16 v0, v22
    invoke-virtual { v5, v0, v4 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 419
    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;
    const/4 v6, -1
    const/16 v7, 48
    move/from16 v0, v21
    invoke-direct { v4, v6, v0, v7 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V
  .line 420
    move/from16 v0, v21
    invoke-virtual { v4, v0 }, Landroid/widget/FrameLayout$LayoutParams;->setMarginStart(I)V
  .line 421
    move-object/from16 v0, v23
    move/from16 v1, v21
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->setMinimumHeight(I)V
  .line 422
    move-object/from16 v0, v23
    invoke-virtual { v5, v0, v4 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 423
    if-eqz v14, :L83
  .line 425
    new-instance v6, Landroid/widget/LinearLayout;
    move-object/from16 v0, p0
    iget-object v4, v0, Lcom/techno/technoui/l51/L51Card;->ctx:Landroid/content/Context;
    invoke-direct { v6, v4 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
  .line 426
    const v4, -856756498
    invoke-virtual { v6, v4 }, Landroid/widget/LinearLayout;->setBackgroundColor(I)V
  .line 427
    const/4 v4, 0
    const/4 v7, 0
    const/4 v8, 0
    move/from16 v0, v21
    invoke-virtual { v6, v0, v4, v7, v8 }, Landroid/widget/LinearLayout;->setPaddingRelative(IIII)V
  .line 428
    new-instance v7, Landroid/widget/LinearLayout;
    move-object/from16 v0, p0
    iget-object v4, v0, Lcom/techno/technoui/l51/L51Card;->ctx:Landroid/content/Context;
    invoke-direct { v7, v4 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
  .line 429
    const/4 v4, 3
    iget-object v8, v15, Landroid/app/Notification;->actions:[Landroid/app/Notification$Action;
    array-length v8, v8
    invoke-static { v4, v8 }, Ljava/lang/Math;->min(II)I
    move-result v8
  .line 430
    const/4 v4, 0
  :L80
    if-ge v4, v8, :L82
  .line 431
    iget-object v9, v15, Landroid/app/Notification;->actions:[Landroid/app/Notification$Action;
    aget-object v9, v9, v4
  .line 432
    const/high16 v10, 0x41500000
    const/high16 v11, 0x8a000000
    const/4 v12, 1
    move-object/from16 v0, p0
    invoke-virtual { v0, v10, v11, v12 }, Lcom/techno/technoui/l51/L51Card;->tv(FIZ)Landroid/widget/TextView;
    move-result-object v10
  .line 433
    iget-object v11, v9, Landroid/app/Notification$Action;->title:Ljava/lang/CharSequence;
    invoke-virtual { v10, v11 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 434
    const v11, 8388627
    invoke-virtual { v10, v11 }, Landroid/widget/TextView;->setGravity(I)V
  .line 435
    move-object/from16 v0, p0
    iget-object v11, v0, Lcom/techno/technoui/l51/L51Card;->ctx:Landroid/content/Context;
    const/high16 v12, 0x41000000
    invoke-static { v11, v12 }, Lcom/techno/technoui/l51/L51Res;->dp(Landroid/content/Context;F)I
    move-result v11
    const/4 v12, 0
    const/4 v13, 0
    const/4 v14, 0
    invoke-virtual { v10, v11, v12, v13, v14 }, Landroid/widget/TextView;->setPaddingRelative(IIII)V
  .line 436
    const/4 v11, 1
    invoke-virtual { v10, v11 }, Landroid/widget/TextView;->setClickable(Z)V
  .line 437
    new-instance v11, Lcom/techno/technoui/l51/L51Card$3;
    move-object/from16 v0, p0
    invoke-direct { v11, v0, v9 }, Lcom/techno/technoui/l51/L51Card$3;-><init>(Lcom/techno/technoui/l51/L51Card;Landroid/app/Notification$Action;)V
    invoke-virtual { v10, v11 }, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 443
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v11, 0
    move-object/from16 v0, p0
    iget-object v12, v0, Lcom/techno/technoui/l51/L51Card;->ctx:Landroid/content/Context;
    const/high16 v13, 0x42400000
    invoke-static { v12, v13 }, Lcom/techno/technoui/l51/L51Res;->dp(Landroid/content/Context;F)I
    move-result v12
    const/high16 v13, 0x3f800000
    invoke-direct { v9, v11, v12, v13 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
    invoke-virtual { v7, v10, v9 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 430
    add-int/lit8 v4, v4, 1
    goto :L80
  :L81
  .line 401
    move-exception v4
    move-object v4, v5
    goto/16 :L79
  :L82
  .line 445
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v8, -1
    const/4 v9, -2
    invoke-direct { v4, v8, v9 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v6, v7, v4 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 446
    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;
    const/4 v7, -1
    const/4 v8, -2
    const/16 v9, 80
    invoke-direct { v4, v7, v8, v9 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V
    invoke-virtual { v5, v6, v4 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  :L83
    move-object v4, v5
  .line 448
    goto/16 :L2
  :L84
  .line 450
    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;
    move/from16 v0, v21
    move/from16 v1, v21
    invoke-direct { v5, v0, v1 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    move-object/from16 v0, v22
    invoke-virtual { v9, v0, v5 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 451
    move-object/from16 v0, v23
    invoke-virtual { v9, v0, v4 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    move-object v4, v9
  .line 452
    goto/16 :L2
  :L85
  .line 379
    move-exception v4
    goto/16 :L48
  :L86
  .line 220
    move-exception v11
    goto/16 :L20
  :L87
    move-object v5, v4
    goto/16 :L14
  :L88
    move-object v4, v5
    goto/16 :L13
  .line 412
  :L89
  .array-data 4
    0x33000000
    0x0
  .end array-data
.end method

.method public dismiss(FJZJ)V
  .registers 14
  .prologue
    const/4 v4, 0
  .line 662
    cmpg-float v0, p1, v4
    if-ltz v0, :L0
    cmpl-float v0, p1, v4
    if-nez v0, :L4
    invoke-virtual { p0 }, Lcom/techno/technoui/l51/L51Card;->getTranslationX()F
    move-result v0
    cmpg-float v0, v0, v4
    if-gez v0, :L4
  :L0
    invoke-virtual { p0 }, Lcom/techno/technoui/l51/L51Card;->getWidth()I
    move-result v0
    neg-int v0, v0
    int-to-float v0, v0
  :L1
  .line 664
    const-wide/16 v2, 0
    cmp-long v1, p5, v2
    if-nez v1, :L2
  .line 665
    const-wide/16 v2, 400
  .line 666
    cmpl-float v1, p1, v4
    if-eqz v1, :L5
  .line 667
    invoke-virtual { p0 }, Lcom/techno/technoui/l51/L51Card;->getTranslationX()F
    move-result v1
    sub-float v1, v0, v1
    invoke-static { v1 }, Ljava/lang/Math;->abs(F)F
    move-result v1
    const/high16 v4, 0x447a0000
    mul-float/2addr v1, v4
    invoke-static { p1 }, Ljava/lang/Math;->abs(F)F
    move-result v4
    div-float/2addr v1, v4
    float-to-long v4, v1
    invoke-static { v2, v3, v4, v5 }, Ljava/lang/Math;->min(JJ)J
    move-result-wide p5
  :L2
  .line 674
    sget-object v1, Lcom/techno/technoui/l51/L51Card;->TRANSLATION_X:Landroid/util/Property;
    const/4 v2, 1
    new-array v2, v2, [F
    const/4 v3, 0
    aput v0, v2, v3
    invoke-static { p0, v1, v2 }, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;
    move-result-object v1
  .line 675
    if-eqz p4, :L6
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Card;->fastOutLinearIn:Landroid/view/animation/Interpolator;
  :L3
    invoke-virtual { v1, v0 }, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V
  .line 676
    invoke-virtual { v1, p5, p6 }, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;
  .line 677
    invoke-virtual { v1, p2, p3 }, Landroid/animation/ObjectAnimator;->setStartDelay(J)V
  .line 679
    new-instance v0, Lcom/techno/technoui/l51/L51Card$5;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/l51/L51Card$5;-><init>(Lcom/techno/technoui/l51/L51Card;)V
    invoke-virtual { v1, v0 }, Landroid/animation/ObjectAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
  .line 685
    new-instance v0, Lcom/techno/technoui/l51/L51Card$6;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/l51/L51Card$6;-><init>(Lcom/techno/technoui/l51/L51Card;)V
    invoke-virtual { v1, v0 }, Landroid/animation/ObjectAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V
  .line 691
    invoke-virtual { v1 }, Landroid/animation/ObjectAnimator;->start()V
  .line 692
    return-void
  :L4
  .line 662
    invoke-virtual { p0 }, Lcom/techno/technoui/l51/L51Card;->getWidth()I
    move-result v0
    int-to-float v0, v0
    goto :L1
  :L5
  .line 669
    const-wide/16 p5, 200
    goto :L2
  :L6
  .line 675
    new-instance v0, Landroid/view/animation/LinearInterpolator;
    invoke-direct { v0 }, Landroid/view/animation/LinearInterpolator;-><init>()V
    goto :L3
.end method

.method fallback()Landroid/view/View;
  .registers 6
  .prologue
    const/4 v4, 0
  .line 122
    new-instance v0, Landroid/widget/TextView;
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Card;->ctx:Landroid/content/Context;
    invoke-direct { v0, v1 }, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
  .line 123
    invoke-virtual { p0 }, Lcom/techno/technoui/l51/L51Card;->appLabel()Ljava/lang/CharSequence;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 124
    const/high16 v1, 0xde000000
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 125
    const/4 v1, 2
    const/high16 v2, 0x41800000
    invoke-virtual { v0, v1, v2 }, Landroid/widget/TextView;->setTextSize(IF)V
  .line 126
    const/16 v1, 16
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setGravity(I)V
  .line 127
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Card;->ctx:Landroid/content/Context;
    const/high16 v2, 0x42800000
    invoke-static { v1, v2 }, Lcom/techno/technoui/l51/L51Res;->dp(Landroid/content/Context;F)I
    move-result v1
    iget-object v2, p0, Lcom/techno/technoui/l51/L51Card;->ctx:Landroid/content/Context;
    const/high16 v3, 0x41000000
    invoke-static { v2, v3 }, Lcom/techno/technoui/l51/L51Res;->dp(Landroid/content/Context;F)I
    move-result v2
    invoke-virtual { v0, v1, v4, v2, v4 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 128
    return-object v0
.end method

.method fire(Landroid/app/PendingIntent;Z)V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L4
  .catch Ljava/lang/Throwable; { :L2 .. :L3 } :L5
  .registers 4
  .prologue
  .line 478
    if-eqz p1, :L1
  :L0
  .line 479
    invoke-virtual { p1 }, Landroid/app/PendingIntent;->send()V
  :L1
  .line 484
    if-eqz p2, :L3
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Card;->sbn:Landroid/service/notification/StatusBarNotification;
    invoke-virtual { v0 }, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;
    move-result-object v0
    iget v0, v0, Landroid/app/Notification;->flags:I
    and-int/lit8 v0, v0, 16
    if-eqz v0, :L3
  :L2
  .line 486
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Card;->sbn:Landroid/service/notification/StatusBarNotification;
    invoke-virtual { v0 }, Landroid/service/notification/StatusBarNotification;->getKey()Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lcom/techno/technoui/UiNotificationListener;->cancel(Ljava/lang/String;)V
  :L3
  .line 491
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Card;->host:Lcom/techno/technoui/l51/L51Card$Host;
    invoke-interface { v0 }, Lcom/techno/technoui/l51/L51Card$Host;->close()V
  .line 492
    return-void
  :L4
  .line 481
    move-exception v0
    goto :L1
  :L5
  .line 487
    move-exception v0
    goto :L3
.end method

.method formatTime(J)Ljava/lang/CharSequence;
  .registers 10
  .prologue
  .line 468
    new-instance v0, Ljava/util/Date;
    invoke-direct { v0, p1, p2 }, Ljava/util/Date;-><init>(J)V
  .line 469
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v2
  .line 470
    sub-long/2addr v2, p1
    const-wide/32 v4, 86400000
    cmp-long v1, v2, v4
    if-gez v1, :L1
    invoke-static { p1, p2 }, Landroid/text/format/DateUtils;->isToday(J)Z
    move-result v1
    if-eqz v1, :L1
  .line 471
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Card;->ctx:Landroid/content/Context;
    invoke-static { v1 }, Landroid/text/format/DateFormat;->getTimeFormat(Landroid/content/Context;)Ljava/text/DateFormat;
    move-result-object v1
    invoke-virtual { v1, v0 }, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;
    move-result-object v0
  :L0
  .line 473
    return-object v0
  :L1
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Card;->ctx:Landroid/content/Context;
    invoke-static { v1 }, Landroid/text/format/DateFormat;->getDateFormat(Landroid/content/Context;)Ljava/text/DateFormat;
    move-result-object v1
    invoke-virtual { v1, v0 }, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;
    move-result-object v0
    goto :L0
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 10
  .prologue
    const/4 v7, 0
    const/4 v2, 0
    const/4 v1, 1
  .line 573
    invoke-virtual { p0 }, Lcom/techno/technoui/l51/L51Card;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I
    move-result v0
  .line 574
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getAction()I
    move-result v3
    packed-switch v3, :L11
  :L0
    move v1, v2
  :L1
  .line 609
    return v1
  :L2
  .line 576
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/l51/L51Card;->downX:F
  .line 577
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/l51/L51Card;->downY:F
  .line 578
    iput-boolean v2, p0, Lcom/techno/technoui/l51/L51Card;->swiping:Z
  .line 579
    iput-boolean v2, p0, Lcom/techno/technoui/l51/L51Card;->dragExpand:Z
    goto :L0
  :L3
  .line 582
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v3
    iget v4, p0, Lcom/techno/technoui/l51/L51Card;->downX:F
    sub-float/2addr v3, v4
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v4
    iget v5, p0, Lcom/techno/technoui/l51/L51Card;->downY:F
    sub-float/2addr v4, v5
  .line 583
    iget-boolean v5, p0, Lcom/techno/technoui/l51/L51Card;->swiping:Z
    if-nez v5, :L0
    iget-boolean v5, p0, Lcom/techno/technoui/l51/L51Card;->dragExpand:Z
    if-nez v5, :L0
  .line 584
    invoke-static { v3 }, Ljava/lang/Math;->abs(F)F
    move-result v5
    int-to-float v6, v0
    cmpl-float v5, v5, v6
    if-lez v5, :L7
    invoke-static { v3 }, Ljava/lang/Math;->abs(F)F
    move-result v5
    invoke-static { v4 }, Ljava/lang/Math;->abs(F)F
    move-result v6
    cmpl-float v5, v5, v6
    if-lez v5, :L7
    iget-object v5, p0, Lcom/techno/technoui/l51/L51Card;->sbn:Landroid/service/notification/StatusBarNotification;
    invoke-virtual { v5 }, Landroid/service/notification/StatusBarNotification;->isClearable()Z
    move-result v5
    if-eqz v5, :L7
  .line 585
    iput-boolean v1, p0, Lcom/techno/technoui/l51/L51Card;->swiping:Z
  :L4
  .line 590
    iget-boolean v0, p0, Lcom/techno/technoui/l51/L51Card;->swiping:Z
    if-nez v0, :L5
    iget-boolean v0, p0, Lcom/techno/technoui/l51/L51Card;->dragExpand:Z
    if-eqz v0, :L0
  :L5
  .line 591
    invoke-virtual { p0 }, Lcom/techno/technoui/l51/L51Card;->getParent()Landroid/view/ViewParent;
    move-result-object v0
    invoke-interface { v0, v1 }, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V
  .line 592
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Card;->host:Lcom/techno/technoui/l51/L51Card$Host;
    invoke-interface { v0, v1 }, Lcom/techno/technoui/l51/L51Card$Host;->onSwipeState(Z)V
  .line 593
    invoke-static { }, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/l51/L51Card;->vt:Landroid/view/VelocityTracker;
  .line 594
    iget-boolean v0, p0, Lcom/techno/technoui/l51/L51Card;->dragExpand:Z
    if-eqz v0, :L1
  .line 595
    cmpl-float v0, v4, v7
    if-lez v0, :L10
    move v0, v1
  :L6
    invoke-virtual { p0, v0, v1 }, Lcom/techno/technoui/l51/L51Card;->setExpanded(ZZ)V
  .line 596
    iput-boolean v2, p0, Lcom/techno/technoui/l51/L51Card;->dragExpand:Z
  .line 597
    iput-boolean v2, p0, Lcom/techno/technoui/l51/L51Card;->swiping:Z
  .line 598
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Card;->vt:Landroid/view/VelocityTracker;
    invoke-virtual { v0 }, Landroid/view/VelocityTracker;->recycle()V
  .line 599
    const/4 v0, 0
    iput-object v0, p0, Lcom/techno/technoui/l51/L51Card;->vt:Landroid/view/VelocityTracker;
    goto :L1
  :L7
  .line 586
    invoke-static { v4 }, Ljava/lang/Math;->abs(F)F
    move-result v5
    mul-int/lit8 v0, v0, 2
    int-to-float v0, v0
    cmpl-float v0, v5, v0
    if-lez v0, :L4
    invoke-static { v4 }, Ljava/lang/Math;->abs(F)F
    move-result v0
    invoke-static { v3 }, Ljava/lang/Math;->abs(F)F
    move-result v3
    const/high16 v5, 0x3fc00000
    mul-float/2addr v3, v5
    cmpl-float v0, v0, v3
    if-lez v0, :L4
    iget-boolean v0, p0, Lcom/techno/technoui/l51/L51Card;->expandable:Z
    if-eqz v0, :L4
    cmpl-float v0, v4, v7
    if-lez v0, :L9
    move v0, v1
  :L8
    iget-boolean v3, p0, Lcom/techno/technoui/l51/L51Card;->expanded:Z
    if-eq v0, v3, :L4
  .line 588
    iput-boolean v1, p0, Lcom/techno/technoui/l51/L51Card;->dragExpand:Z
    goto :L4
  :L9
    move v0, v2
  .line 586
    goto :L8
  :L10
    move v0, v2
  .line 595
    goto :L6
  .line 574
  :L11
  .packed-switch 0
    :L2
    :L0
    :L3
  .end packed-switch
.end method

.method protected onLayout(ZIIII)V
  .registers 10
  .prologue
    const/4 v3, 0
  .line 522
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Card;->small:Landroid/view/View;
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Card;->small:Landroid/view/View;
    invoke-virtual { v1 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v1
    iget-object v2, p0, Lcom/techno/technoui/l51/L51Card;->small:Landroid/view/View;
    invoke-virtual { v2 }, Landroid/view/View;->getMeasuredHeight()I
    move-result v2
    invoke-virtual { v0, v3, v3, v1, v2 }, Landroid/view/View;->layout(IIII)V
  .line 523
    iget-boolean v0, p0, Lcom/techno/technoui/l51/L51Card;->expandable:Z
    if-eqz v0, :L0
  .line 524
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Card;->big:Landroid/view/View;
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Card;->big:Landroid/view/View;
    invoke-virtual { v1 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v1
    iget-object v2, p0, Lcom/techno/technoui/l51/L51Card;->big:Landroid/view/View;
    invoke-virtual { v2 }, Landroid/view/View;->getMeasuredHeight()I
    move-result v2
    invoke-virtual { v0, v3, v3, v1, v2 }, Landroid/view/View;->layout(IIII)V
  :L0
  .line 526
    return-void
.end method

.method protected onMeasure(II)V
  .registers 11
  .prologue
    const/high16 v7, 0x80000000
    const/high16 v6, 0x43800000
    const/high16 v5, 0x42800000
    const/high16 v4, 0x40000000
  .line 497
    invoke-static { p1 }, Landroid/view/View$MeasureSpec;->getSize(I)I
    move-result v1
  .line 498
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Card;->small:Landroid/view/View;
    invoke-static { v1, v4 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v2
    iget v3, p0, Lcom/techno/technoui/l51/L51Card;->smallH:I
    invoke-static { v3, v7 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v3
    invoke-virtual { v0, v2, v3 }, Landroid/view/View;->measure(II)V
  .line 499
    iget v0, p0, Lcom/techno/technoui/l51/L51Card;->smallH:I
    iget-object v2, p0, Lcom/techno/technoui/l51/L51Card;->small:Landroid/view/View;
    invoke-virtual { v2 }, Landroid/view/View;->getMeasuredHeight()I
    move-result v2
    invoke-static { v0, v2 }, Ljava/lang/Math;->max(II)I
    move-result v0
  .line 500
    iget-object v2, p0, Lcom/techno/technoui/l51/L51Card;->ctx:Landroid/content/Context;
    invoke-static { v2, v5 }, Lcom/techno/technoui/l51/L51Res;->dp(Landroid/content/Context;F)I
    move-result v2
    iget-object v3, p0, Lcom/techno/technoui/l51/L51Card;->ctx:Landroid/content/Context;
    invoke-static { v3, v5 }, Lcom/techno/technoui/l51/L51Res;->dp(Landroid/content/Context;F)I
    move-result v3
    invoke-static { v0, v3 }, Ljava/lang/Math;->min(II)I
    move-result v0
    invoke-static { v2, v0 }, Ljava/lang/Math;->max(II)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/l51/L51Card;->smallH:I
  .line 501
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Card;->small:Landroid/view/View;
    instance-of v0, v0, Landroid/widget/FrameLayout;
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Card;->small:Landroid/view/View;
    check-cast v0, Landroid/widget/FrameLayout;
    invoke-virtual { v0 }, Landroid/widget/FrameLayout;->getChildCount()I
    move-result v0
    const/4 v2, 1
    if-ne v0, v2, :L0
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Card;->sbn:Landroid/service/notification/StatusBarNotification;
    invoke-virtual { v0 }, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;
    move-result-object v0
    iget-object v0, v0, Landroid/app/Notification;->contentView:Landroid/widget/RemoteViews;
    if-eqz v0, :L0
  .line 502
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Card;->ctx:Landroid/content/Context;
    invoke-static { v0, v5 }, Lcom/techno/technoui/l51/L51Res;->dp(Landroid/content/Context;F)I
    move-result v0
    iget-object v2, p0, Lcom/techno/technoui/l51/L51Card;->small:Landroid/view/View;
    invoke-virtual { v2 }, Landroid/view/View;->getMeasuredHeight()I
    move-result v2
    invoke-static { v0, v2 }, Ljava/lang/Math;->max(II)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/l51/L51Card;->smallH:I
  :L0
  .line 504
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Card;->small:Landroid/view/View;
    invoke-static { v1, v4 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v2
    iget v3, p0, Lcom/techno/technoui/l51/L51Card;->smallH:I
    invoke-static { v3, v4 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v3
    invoke-virtual { v0, v2, v3 }, Landroid/view/View;->measure(II)V
  .line 505
    iget-boolean v0, p0, Lcom/techno/technoui/l51/L51Card;->expandable:Z
    if-eqz v0, :L2
  .line 506
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Card;->big:Landroid/view/View;
    invoke-static { v1, v4 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v2
    iget-object v3, p0, Lcom/techno/technoui/l51/L51Card;->ctx:Landroid/content/Context;
    invoke-static { v3, v6 }, Lcom/techno/technoui/l51/L51Res;->dp(Landroid/content/Context;F)I
    move-result v3
    invoke-static { v3, v7 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v3
    invoke-virtual { v0, v2, v3 }, Landroid/view/View;->measure(II)V
  .line 507
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Card;->ctx:Landroid/content/Context;
    const/high16 v2, 0x42820000
    invoke-static { v0, v2 }, Lcom/techno/technoui/l51/L51Res;->dp(Landroid/content/Context;F)I
    move-result v0
    iget-object v2, p0, Lcom/techno/technoui/l51/L51Card;->big:Landroid/view/View;
    invoke-virtual { v2 }, Landroid/view/View;->getMeasuredHeight()I
    move-result v2
    iget-object v3, p0, Lcom/techno/technoui/l51/L51Card;->ctx:Landroid/content/Context;
    invoke-static { v3, v6 }, Lcom/techno/technoui/l51/L51Res;->dp(Landroid/content/Context;F)I
    move-result v3
    invoke-static { v2, v3 }, Ljava/lang/Math;->min(II)I
    move-result v2
    invoke-static { v0, v2 }, Ljava/lang/Math;->max(II)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/l51/L51Card;->bigH:I
  .line 508
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Card;->big:Landroid/view/View;
    instance-of v0, v0, Landroid/widget/FrameLayout;
    if-eqz v0, :L1
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Card;->big:Landroid/view/View;
    check-cast v0, Landroid/widget/FrameLayout;
    const/4 v2, 0
    invoke-virtual { v0, v2 }, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;
    move-result-object v0
    instance-of v0, v0, Landroid/widget/ImageView;
    if-nez v0, :L1
    iget v0, p0, Lcom/techno/technoui/l51/L51Card;->bigH:I
    iget v2, p0, Lcom/techno/technoui/l51/L51Card;->smallH:I
    if-ge v0, v2, :L1
  .line 509
    iget v0, p0, Lcom/techno/technoui/l51/L51Card;->smallH:I
    iput v0, p0, Lcom/techno/technoui/l51/L51Card;->bigH:I
  :L1
  .line 511
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Card;->big:Landroid/view/View;
    invoke-static { v1, v4 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v2
    iget v3, p0, Lcom/techno/technoui/l51/L51Card;->bigH:I
    invoke-static { v3, v4 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v3
    invoke-virtual { v0, v2, v3 }, Landroid/view/View;->measure(II)V
  :L2
  .line 513
    iget v0, p0, Lcom/techno/technoui/l51/L51Card;->curH:F
    const/4 v2, 0
    cmpg-float v0, v0, v2
    if-gez v0, :L4
  .line 514
    iget-boolean v0, p0, Lcom/techno/technoui/l51/L51Card;->expanded:Z
    if-eqz v0, :L5
    iget v0, p0, Lcom/techno/technoui/l51/L51Card;->bigH:I
    int-to-float v0, v0
  :L3
    iput v0, p0, Lcom/techno/technoui/l51/L51Card;->curH:F
  :L4
  .line 516
    iget v0, p0, Lcom/techno/technoui/l51/L51Card;->curH:F
    invoke-static { v0 }, Ljava/lang/Math;->round(F)I
    move-result v0
    invoke-virtual { p0, v1, v0 }, Lcom/techno/technoui/l51/L51Card;->setMeasuredDimension(II)V
  .line 517
    invoke-virtual { p0 }, Lcom/techno/technoui/l51/L51Card;->applyFade()V
  .line 518
    return-void
  :L5
  .line 514
    iget v0, p0, Lcom/techno/technoui/l51/L51Card;->smallH:I
    int-to-float v0, v0
    goto :L3
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 14
  .prologue
    const-wide/16 v2, 0
    const/4 v11, 0
    const/4 v10, 0
    const/4 v4, 0
    const/4 v7, 1
  .line 625
    iget-boolean v0, p0, Lcom/techno/technoui/l51/L51Card;->swiping:Z
    if-nez v0, :L3
  .line 626
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getAction()I
    move-result v0
    if-eq v0, v7, :L0
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getAction()I
    move-result v0
    const/4 v1, 3
    if-ne v0, v1, :L1
  :L0
  .line 627
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Card;->host:Lcom/techno/technoui/l51/L51Card$Host;
    invoke-interface { v0, v4 }, Lcom/techno/technoui/l51/L51Card$Host;->onSwipeState(Z)V
  :L1
  .line 629
    invoke-super { p0, p1 }, Landroid/view/ViewGroup;->onTouchEvent(Landroid/view/MotionEvent;)Z
    move-result v7
  :L2
  .line 656
    return v7
  :L3
  .line 631
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Card;->vt:Landroid/view/VelocityTracker;
    invoke-virtual { v0, p1 }, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V
  .line 632
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v0
    iget v1, p0, Lcom/techno/technoui/l51/L51Card;->downX:F
    sub-float/2addr v0, v1
  .line 633
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getAction()I
    move-result v1
    packed-switch v1, :L16
    goto :L2
  :L4
  .line 640
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Card;->vt:Landroid/view/VelocityTracker;
    const/16 v1, 1000
    invoke-virtual { v0, v1 }, Landroid/view/VelocityTracker;->computeCurrentVelocity(I)V
  .line 641
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Card;->vt:Landroid/view/VelocityTracker;
    invoke-virtual { v0 }, Landroid/view/VelocityTracker;->getXVelocity()F
    move-result v1
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Card;->vt:Landroid/view/VelocityTracker;
    invoke-virtual { v0 }, Landroid/view/VelocityTracker;->getYVelocity()F
    move-result v5
  .line 642
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Card;->vt:Landroid/view/VelocityTracker;
    invoke-virtual { v0 }, Landroid/view/VelocityTracker;->recycle()V
  .line 643
    iput-object v11, p0, Lcom/techno/technoui/l51/L51Card;->vt:Landroid/view/VelocityTracker;
  .line 644
    iput-boolean v4, p0, Lcom/techno/technoui/l51/L51Card;->swiping:Z
  .line 645
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Card;->host:Lcom/techno/technoui/l51/L51Card$Host;
    invoke-interface { v0, v4 }, Lcom/techno/technoui/l51/L51Card$Host;->onSwipeState(Z)V
  .line 646
    const/high16 v0, 0x42c80000
    invoke-virtual { p0 }, Lcom/techno/technoui/l51/L51Card;->getResources()Landroid/content/res/Resources;
    move-result-object v6
    invoke-virtual { v6 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v6
    iget v6, v6, Landroid/util/DisplayMetrics;->density:F
    mul-float/2addr v6, v0
  .line 647
    invoke-virtual { p0 }, Lcom/techno/technoui/l51/L51Card;->getTranslationX()F
    move-result v0
    invoke-static { v0 }, Ljava/lang/Math;->abs(F)F
    move-result v0
    const v8, 1058642330
    invoke-virtual { p0 }, Lcom/techno/technoui/l51/L51Card;->getWidth()I
    move-result v9
    int-to-float v9, v9
    mul-float/2addr v8, v9
    cmpl-float v0, v0, v8
    if-lez v0, :L11
    move v0, v7
  :L5
  .line 648
    invoke-static { v1 }, Ljava/lang/Math;->abs(F)F
    move-result v8
    cmpl-float v6, v8, v6
    if-lez v6, :L14
    invoke-static { v1 }, Ljava/lang/Math;->abs(F)F
    move-result v6
    invoke-static { v5 }, Ljava/lang/Math;->abs(F)F
    move-result v5
    cmpl-float v5, v6, v5
    if-lez v5, :L14
    cmpl-float v5, v1, v10
    if-lez v5, :L12
    move v5, v7
  :L6
    invoke-virtual { p0 }, Lcom/techno/technoui/l51/L51Card;->getTranslationX()F
    move-result v6
    cmpl-float v6, v6, v10
    if-lez v6, :L13
    move v6, v7
  :L7
    if-ne v5, v6, :L14
    move v5, v7
  :L8
  .line 649
    if-nez v0, :L9
    if-eqz v5, :L15
  :L9
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getAction()I
    move-result v0
    if-ne v0, v7, :L15
    move-object v0, p0
    move-wide v5, v2
  .line 650
    invoke-virtual/range { v0 .. v6 }, Lcom/techno/technoui/l51/L51Card;->dismiss(FJZJ)V
    goto/16 :L2
  :L10
  .line 635
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/l51/L51Card;->setTranslationX(F)V
  .line 636
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/l51/L51Card;->alphaForOffset(F)F
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/l51/L51Card;->setAlpha(F)V
    goto/16 :L2
  :L11
    move v0, v4
  .line 647
    goto :L5
  :L12
    move v5, v4
  .line 648
    goto :L6
  :L13
    move v6, v4
    goto :L7
  :L14
    move v5, v4
    goto :L8
  :L15
  .line 652
    invoke-virtual { p0 }, Lcom/techno/technoui/l51/L51Card;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0, v10 }, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    const/high16 v1, 0x3f800000
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    const-wide/16 v2, 150
    invoke-virtual { v0, v2, v3 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0, v11 }, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0, v11 }, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/ViewPropertyAnimator;->start()V
    goto/16 :L2
  .line 633
  :L16
  .packed-switch 1
    :L4
    :L10
    :L4
  .end packed-switch
.end method

.method pkgContext()Landroid/content/Context;
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L3
  .registers 4
  :L0
  .prologue
  .line 141
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Card;->ctx:Landroid/content/Context;
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Card;->sbn:Landroid/service/notification/StatusBarNotification;
    invoke-virtual { v1 }, Landroid/service/notification/StatusBarNotification;->getPackageName()Ljava/lang/String;
    move-result-object v1
    const/4 v2, 3
    invoke-virtual { v0, v1, v2 }, Landroid/content/Context;->createPackageContext(Ljava/lang/String;I)Landroid/content/Context;
  :L1
    move-result-object v0
  :L2
  .line 143
    return-object v0
  :L3
  .line 142
    move-exception v0
  .line 143
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Card;->ctx:Landroid/content/Context;
    goto :L2
.end method

.method public setExpanded(ZZ)V
  .registers 7
  .prologue
  .line 542
    iget-boolean v0, p0, Lcom/techno/technoui/l51/L51Card;->expandable:Z
    if-eqz v0, :L0
    iget-boolean v0, p0, Lcom/techno/technoui/l51/L51Card;->expanded:Z
    if-ne p1, v0, :L1
  :L0
  .line 568
    return-void
  :L1
  .line 545
    iput-boolean p1, p0, Lcom/techno/technoui/l51/L51Card;->expanded:Z
  .line 546
    if-eqz p1, :L4
    iget v0, p0, Lcom/techno/technoui/l51/L51Card;->bigH:I
    int-to-float v0, v0
  :L2
  .line 547
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Card;->heightAnim:Landroid/animation/ValueAnimator;
    if-eqz v1, :L3
  .line 548
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Card;->heightAnim:Landroid/animation/ValueAnimator;
    invoke-virtual { v1 }, Landroid/animation/ValueAnimator;->cancel()V
  :L3
  .line 550
    if-nez p2, :L5
  .line 551
    iput v0, p0, Lcom/techno/technoui/l51/L51Card;->curH:F
  .line 552
    invoke-virtual { p0 }, Lcom/techno/technoui/l51/L51Card;->requestLayout()V
  .line 553
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Card;->host:Lcom/techno/technoui/l51/L51Card$Host;
    invoke-interface { v0, p0 }, Lcom/techno/technoui/l51/L51Card$Host;->onHeightChanged(Lcom/techno/technoui/l51/L51Card;)V
    goto :L0
  :L4
  .line 546
    iget v0, p0, Lcom/techno/technoui/l51/L51Card;->smallH:I
    int-to-float v0, v0
    goto :L2
  :L5
  .line 556
    const/4 v1, 2
    new-array v1, v1, [F
    const/4 v2, 0
    iget v3, p0, Lcom/techno/technoui/l51/L51Card;->curH:F
    aput v3, v1, v2
    const/4 v2, 1
    aput v0, v1, v2
    invoke-static { v1 }, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/l51/L51Card;->heightAnim:Landroid/animation/ValueAnimator;
  .line 557
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Card;->heightAnim:Landroid/animation/ValueAnimator;
    const-wide/16 v2, 360
    invoke-virtual { v0, v2, v3 }, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;
  .line 558
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Card;->heightAnim:Landroid/animation/ValueAnimator;
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Card;->fastOutSlowIn:Landroid/view/animation/Interpolator;
    invoke-virtual { v0, v1 }, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V
  .line 559
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Card;->heightAnim:Landroid/animation/ValueAnimator;
    new-instance v1, Lcom/techno/technoui/l51/L51Card$4;
    invoke-direct { v1, p0 }, Lcom/techno/technoui/l51/L51Card$4;-><init>(Lcom/techno/technoui/l51/L51Card;)V
    invoke-virtual { v0, v1 }, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
  .line 567
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Card;->heightAnim:Landroid/animation/ValueAnimator;
    invoke-virtual { v0 }, Landroid/animation/ValueAnimator;->start()V
    goto :L0
.end method

.method smallIconDrawable()Landroid/graphics/drawable/Drawable;
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L3
  .registers 3
  :L0
  .prologue
  .line 457
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Card;->sbn:Landroid/service/notification/StatusBarNotification;
    invoke-virtual { v0 }, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/app/Notification;->getSmallIcon()Landroid/graphics/drawable/Icon;
    move-result-object v0
  .line 458
    if-eqz v0, :L4
  .line 459
    invoke-virtual { p0 }, Lcom/techno/technoui/l51/L51Card;->pkgContext()Landroid/content/Context;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/graphics/drawable/Icon;->loadDrawable(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;
  :L1
    move-result-object v0
  :L2
  .line 464
    return-object v0
  :L3
  .line 461
    move-exception v0
  :L4
  .line 464
    const/4 v0, 0
    goto :L2
.end method

.method tv(FIZ)Landroid/widget/TextView;
  .registers 6
  .prologue
  .line 148
    new-instance v0, Landroid/widget/TextView;
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Card;->ctx:Landroid/content/Context;
    invoke-direct { v0, v1 }, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
  .line 149
    const/4 v1, 2
    invoke-virtual { v0, v1, p1 }, Landroid/widget/TextView;->setTextSize(IF)V
  .line 150
    invoke-virtual { v0, p2 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 151
    if-eqz p3, :L0
  .line 152
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setSingleLine(Z)V
  .line 153
    sget-object v1, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V
  :L0
  .line 155
    return-object v0
.end method
