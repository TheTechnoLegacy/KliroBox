.class public final Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;
.super Landroid/widget/FrameLayout;
.source "H32Recents.java"

.field final static GLOW_PAD:I = 15

.field final static ITEM_W:I = 156

.field final static LIST_W:I = 356

.field final static MARGIN_RIGHT:I = 100

.field final static THUMB_LEFT:I = 110

.field added:Z

.field final barH:I

.field final container:Landroid/widget/FrameLayout;

.field final h:Landroid/os/Handler;

.field final items:Landroid/widget/LinearLayout;

.field onClosed:Ljava/lang/Runnable;

.field open:Z

.field final scale:F

.field final scroller:Landroid/widget/ScrollView;

.field final svc:Landroid/accessibilityservice/AccessibilityService;

.field token:I

.field final wm:Landroid/view/WindowManager;

.method public constructor <init>(Landroid/accessibilityservice/AccessibilityService;)V
  .registers 11
  .prologue
    const/4 v8, 0
    const/16 v7, 83
    const/4 v6, 1
    const/4 v5, -1
    const/4 v4, 0
  .line 48
    invoke-direct { p0, p1 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
  .line 45
    new-instance v0, Landroid/os/Handler;
    invoke-static { }, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;
    move-result-object v1
    invoke-direct { v0, v1 }, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;->h:Landroid/os/Handler;
  .line 49
    iput-object p1, p0, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;->svc:Landroid/accessibilityservice/AccessibilityService;
  .line 50
    const-string v0, "window"
    invoke-virtual { p1, v0 }, Landroid/accessibilityservice/AccessibilityService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/view/WindowManager;
    iput-object v0, p0, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;->wm:Landroid/view/WindowManager;
  .line 51
    const/high16 v0, 0x42400000
    invoke-static { p1, v0 }, Lcom/techno/technoui/themes/honeycomb/H32R;->dp(Landroid/content/Context;F)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;->barH:I
  .line 52
    invoke-virtual { p1 }, Landroid/accessibilityservice/AccessibilityService;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v0
    iget v0, v0, Landroid/util/DisplayMetrics;->density:F
  .line 53
    invoke-virtual { p1 }, Landroid/accessibilityservice/AccessibilityService;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v1
    iget v1, v1, Landroid/util/DisplayMetrics;->widthPixels:I
    int-to-float v1, v1
    div-float v0, v1, v0
  .line 54
    const/high16 v1, 0x3f800000
    const/high16 v2, 0x43f80000
    div-float/2addr v0, v2
    invoke-static { v1, v0 }, Ljava/lang/Math;->min(FF)F
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;->scale:F
  .line 55
    const-string v0, "recents_bg_protect_tile"
    invoke-static { p1, v0 }, Lcom/techno/technoui/themes/honeycomb/H32R;->d(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;->setBackground(Landroid/graphics/drawable/Drawable;)V
  .line 56
    iget v0, p0, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;->barH:I
    invoke-virtual { p0, v4, v4, v4, v0 }, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;->setPadding(IIII)V
  .line 57
    invoke-virtual { p0, v4 }, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;->setClipChildren(Z)V
  .line 59
    new-instance v0, Landroid/widget/FrameLayout;
    invoke-direct { v0, p1 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;->container:Landroid/widget/FrameLayout;
  .line 60
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;->container:Landroid/widget/FrameLayout;
    invoke-virtual { v0, v4 }, Landroid/widget/FrameLayout;->setClipChildren(Z)V
  .line 62
    new-instance v0, Landroid/widget/ImageView;
    invoke-direct { v0, p1 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
  .line 63
    const-string v1, "recents_blue_glow"
    invoke-static { p1, v1 }, Lcom/techno/technoui/themes/honeycomb/H32R;->d(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V
  .line 64
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;
    const/high16 v2, 0x43e40000
    invoke-static { p1, v2 }, Lcom/techno/technoui/themes/honeycomb/H32R;->dp(Landroid/content/Context;F)I
    move-result v2
    const/high16 v3, 0x42f00000
    invoke-static { p1, v3 }, Lcom/techno/technoui/themes/honeycomb/H32R;->dp(Landroid/content/Context;F)I
    move-result v3
    invoke-direct { v1, v2, v3, v7 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V
  .line 65
    const/high16 v2, 0x42440000
    invoke-static { p1, v2 }, Lcom/techno/technoui/themes/honeycomb/H32R;->dp(Landroid/content/Context;F)I
    move-result v2
    neg-int v2, v2
    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I
  .line 66
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;->container:Landroid/widget/FrameLayout;
    invoke-virtual { v2, v0, v1 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 68
    new-instance v0, Landroid/widget/ScrollView;
    invoke-direct { v0, p1 }, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;->scroller:Landroid/widget/ScrollView;
  .line 69
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;->scroller:Landroid/widget/ScrollView;
    invoke-virtual { v0, v6 }, Landroid/widget/ScrollView;->setVerticalFadingEdgeEnabled(Z)V
  .line 70
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;->scroller:Landroid/widget/ScrollView;
    const/high16 v1, 0x41a00000
    invoke-static { p1, v1 }, Lcom/techno/technoui/themes/honeycomb/H32R;->dp(Landroid/content/Context;F)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/widget/ScrollView;->setFadingEdgeLength(I)V
  .line 71
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;->scroller:Landroid/widget/ScrollView;
    invoke-virtual { v0, v4 }, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V
  .line 72
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;->scroller:Landroid/widget/ScrollView;
    invoke-virtual { v0, v6 }, Landroid/widget/ScrollView;->setFillViewport(Z)V
  .line 73
    new-instance v0, Landroid/widget/LinearLayout;
    invoke-direct { v0, p1 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;->items:Landroid/widget/LinearLayout;
  .line 74
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;->items:Landroid/widget/LinearLayout;
    invoke-virtual { v0, v6 }, Landroid/widget/LinearLayout;->setOrientation(I)V
  .line 75
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;->items:Landroid/widget/LinearLayout;
    const/16 v1, 80
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->setGravity(I)V
  .line 76
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;->scroller:Landroid/widget/ScrollView;
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;->items:Landroid/widget/LinearLayout;
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;
    const/4 v3, -2
    invoke-direct { v2, v5, v3 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v0, v1, v2 }, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 77
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;
    const/high16 v1, 0x43b20000
    invoke-static { p1, v1 }, Lcom/techno/technoui/themes/honeycomb/H32R;->dp(Landroid/content/Context;F)I
    move-result v1
    const/4 v2, 3
    invoke-direct { v0, v1, v5, v2 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V
  .line 78
    const/high16 v1, 0x42c80000
    invoke-static { p1, v1 }, Lcom/techno/technoui/themes/honeycomb/H32R;->dp(Landroid/content/Context;F)I
    move-result v1
    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I
  .line 79
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;->container:Landroid/widget/FrameLayout;
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;->scroller:Landroid/widget/ScrollView;
    invoke-virtual { v1, v2, v0 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 82
    new-instance v0, Landroid/widget/ImageView;
    invoke-direct { v0, p1 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
  .line 83
    const-string v1, "ic_sysbar_back_ime"
    invoke-static { p1, v1 }, Lcom/techno/technoui/themes/honeycomb/H32R;->d(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
  .line 84
    sget-object v1, Landroid/widget/ImageView$ScaleType;->CENTER:Landroid/widget/ImageView$ScaleType;
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V
  .line 85
    new-instance v1, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents$1;
    invoke-direct { v1, p0 }, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents$1;-><init>(Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;)V
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 91
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;
    const/16 v2, 80
    iget v3, p0, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;->barH:I
    invoke-direct { v1, v2, v3, v7 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V
  .line 92
    iget v2, p0, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;->barH:I
    neg-int v2, v2
    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I
  .line 93
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;->container:Landroid/widget/FrameLayout;
    invoke-virtual { v2, v0, v1 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 95
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;
    const/high16 v1, 0x43e40000
    invoke-static { p1, v1 }, Lcom/techno/technoui/themes/honeycomb/H32R;->dp(Landroid/content/Context;F)I
    move-result v1
    invoke-direct { v0, v1, v5, v7 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V
  .line 96
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;->container:Landroid/widget/FrameLayout;
    invoke-virtual { p0, v1, v0 }, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 97
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;->container:Landroid/widget/FrameLayout;
    invoke-virtual { v0, v8 }, Landroid/widget/FrameLayout;->setPivotX(F)V
  .line 98
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;->container:Landroid/widget/FrameLayout;
    invoke-virtual { v0, v8 }, Landroid/widget/FrameLayout;->setPivotY(F)V
  .line 99
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;->container:Landroid/widget/FrameLayout;
    iget v1, p0, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;->scale:F
    invoke-virtual { v0, v1 }, Landroid/widget/FrameLayout;->setScaleX(F)V
  .line 100
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;->container:Landroid/widget/FrameLayout;
    iget v1, p0, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;->scale:F
    invoke-virtual { v0, v1 }, Landroid/widget/FrameLayout;->setScaleY(F)V
  .line 101
    return-void
.end method

.method public destroy()V
  .registers 2
  .prologue
  .line 356
    const/4 v0, 0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;->hide(Z)V
  .line 357
    return-void
.end method

.method fill(Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List",
      "<[",
      "Ljava/lang/Object;",
      ">;)V"
    }
  .end annotation
  .registers 7
  .prologue
    const/4 v4, -2
  .line 264
    invoke-interface { p1 }, Ljava/util/List;->size()I
    move-result v0
    add-int/lit8 v0, v0, -1
    move v1, v0
  :L0
    if-ltz v1, :L1
  .line 265
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;->items:Landroid/widget/LinearLayout;
    invoke-interface { p1, v1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Ljava/lang/Object;
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;->item([Ljava/lang/Object;)Landroid/view/View;
    move-result-object v0
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v3, v4, v4 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v2, v0, v3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 264
    add-int/lit8 v0, v1, -1
    move v1, v0
    goto :L0
  :L1
  .line 267
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;->scroller:Landroid/widget/ScrollView;
    new-instance v1, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents$7;
    invoke-direct { v1, p0 }, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents$7;-><init>(Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;)V
    invoke-virtual { v0, v1 }, Landroid/widget/ScrollView;->post(Ljava/lang/Runnable;)Z
  .line 273
    return-void
.end method

.method finish()V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L2
  .registers 2
  .prologue
  .line 176
    iget-boolean v0, p0, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;->added:Z
    if-eqz v0, :L1
  .line 177
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;->added:Z
  :L0
  .line 179
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;->wm:Landroid/view/WindowManager;
    invoke-interface { v0, p0 }, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
  :L1
  .line 184
    return-void
  :L2
  .line 180
    move-exception v0
    goto :L1
.end method

.method public hide(Z)V
  .registers 8
  .prologue
    const-wide/16 v4, 250
  .line 143
    iget-boolean v0, p0, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;->added:Z
    if-eqz v0, :L0
    iget-boolean v0, p0, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;->open:Z
    if-nez v0, :L1
  :L0
  .line 173
    return-void
  :L1
  .line 146
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;->open:Z
  .line 147
    iget v0, p0, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;->token:I
    add-int/lit8 v0, v0, 1
    iput v0, p0, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;->token:I
  .line 148
    if-nez p1, :L2
  .line 149
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;->finish()V
    goto :L0
  :L2
  .line 152
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;->container:Landroid/widget/FrameLayout;
    invoke-virtual { v0 }, Landroid/widget/FrameLayout;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    const/high16 v1, 0x43480000
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0, v4, v5 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    new-instance v1, Landroid/view/animation/AccelerateInterpolator;
    const/high16 v2, 0x40200000
    invoke-direct { v1, v2 }, Landroid/view/animation/AccelerateInterpolator;-><init>(F)V
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;
  .line 153
    const/4 v0, 2
    new-array v0, v0, [I
    fill-array-data v0, :L3
    invoke-static { v0 }, Landroid/animation/ValueAnimator;->ofInt([I)Landroid/animation/ValueAnimator;
    move-result-object v0
  .line 154
    invoke-virtual { v0, v4, v5 }, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;
  .line 155
    new-instance v1, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents$4;
    invoke-direct { v1, p0 }, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents$4;-><init>(Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;)V
    invoke-virtual { v0, v1 }, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
  .line 163
    invoke-virtual { v0 }, Landroid/animation/ValueAnimator;->start()V
  .line 164
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;->h:Landroid/os/Handler;
    new-instance v1, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents$5;
    invoke-direct { v1, p0 }, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents$5;-><init>(Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;)V
    const-wide/16 v2, 260
    invoke-virtual { v0, v1, v2, v3 }, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
  .line 170
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;->onClosed:Ljava/lang/Runnable;
    if-eqz v0, :L0
  .line 171
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;->onClosed:Ljava/lang/Runnable;
    invoke-interface { v0 }, Ljava/lang/Runnable;->run()V
    goto :L0
  .line 153
  :L3
  .array-data 4
    0xff
    0x0
  .end array-data
.end method

.method public isShowing()Z
  .registers 2
  .prologue
  .line 187
    iget-boolean v0, p0, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;->added:Z
    if-eqz v0, :L1
    iget-boolean v0, p0, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;->open:Z
    if-eqz v0, :L1
    const/4 v0, 1
  :L0
    return v0
  :L1
    const/4 v0, 0
    goto :L0
.end method

.method item([Ljava/lang/Object;)Landroid/view/View;
  .registers 13
  .prologue
    const/high16 v10, 0x42dc0000
    const/16 v9, 51
    const/4 v8, -2
    const/high16 v7, 0x42800000
    const/4 v6, 1
  .line 277
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;->svc:Landroid/accessibilityservice/AccessibilityService;
  .line 278
    new-instance v2, Landroid/widget/FrameLayout;
    invoke-direct { v2, v1 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
  .line 279
    invoke-virtual { v2, v6 }, Landroid/widget/FrameLayout;->setClickable(Z)V
  .line 280
    const-string v0, "recents_thumbnail_bg_selector"
    invoke-static { v1, v0 }, Lcom/techno/technoui/themes/honeycomb/H32R;->d(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    invoke-virtual { v2, v0 }, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V
  .line 281
    const/high16 v0, 0x431c0000
    invoke-static { v1, v0 }, Lcom/techno/technoui/themes/honeycomb/H32R;->dp(Landroid/content/Context;F)I
    move-result v0
    invoke-static { v1, v10 }, Lcom/techno/technoui/themes/honeycomb/H32R;->dp(Landroid/content/Context;F)I
    move-result v3
  .line 282
    new-instance v4, Landroid/widget/ImageView;
    invoke-direct { v4, v1 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
  .line 283
    sget-object v5, Landroid/widget/ImageView$ScaleType;->CENTER:Landroid/widget/ImageView$ScaleType;
    invoke-virtual { v4, v5 }, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V
  .line 284
    const/4 v5, 3
    aget-object v5, p1, v5
    invoke-virtual { p0, v5, v0, v3 }, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;->thumbDrawable(Ljava/lang/Object;II)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    invoke-virtual { v4, v0 }, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
  .line 285
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;
    invoke-direct { v0, v8, v8, v9 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V
  .line 286
    invoke-static { v1, v10 }, Lcom/techno/technoui/themes/honeycomb/H32R;->dp(Landroid/content/Context;F)I
    move-result v3
    iput v3, v0, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I
  .line 287
    invoke-virtual { v2, v4, v0 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 288
    new-instance v3, Landroid/widget/ImageView;
    invoke-direct { v3, v1 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
  .line 289
    invoke-virtual { v3, v6 }, Landroid/widget/ImageView;->setAdjustViewBounds(Z)V
  .line 290
    invoke-static { v1, v7 }, Lcom/techno/technoui/themes/honeycomb/H32R;->dp(Landroid/content/Context;F)I
    move-result v0
    invoke-virtual { v3, v0 }, Landroid/widget/ImageView;->setMaxWidth(I)V
  .line 291
    invoke-static { v1, v7 }, Lcom/techno/technoui/themes/honeycomb/H32R;->dp(Landroid/content/Context;F)I
    move-result v0
    invoke-virtual { v3, v0 }, Landroid/widget/ImageView;->setMaxHeight(I)V
  .line 292
    aget-object v0, p1, v6
    check-cast v0, Landroid/graphics/drawable/Drawable;
    invoke-virtual { v3, v0 }, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
  .line 293
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;
    invoke-static { v1, v7 }, Lcom/techno/technoui/themes/honeycomb/H32R;->dp(Landroid/content/Context;F)I
    move-result v4
    invoke-static { v1, v7 }, Lcom/techno/technoui/themes/honeycomb/H32R;->dp(Landroid/content/Context;F)I
    move-result v5
    invoke-direct { v0, v4, v5, v9 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V
  .line 294
    const/high16 v4, 0x43030000
    invoke-static { v1, v4 }, Lcom/techno/technoui/themes/honeycomb/H32R;->dp(Landroid/content/Context;F)I
    move-result v4
    iput v4, v0, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I
  .line 295
    const/high16 v4, 0x41500000
    invoke-static { v1, v4 }, Lcom/techno/technoui/themes/honeycomb/H32R;->dp(Landroid/content/Context;F)I
    move-result v4
    iput v4, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I
  .line 296
    invoke-virtual { v2, v3, v0 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 297
    new-instance v0, Landroid/view/View;
    invoke-direct { v0, v1 }, Landroid/view/View;-><init>(Landroid/content/Context;)V
  .line 298
    const-string v3, "recents_callout_line"
    invoke-static { v1, v3 }, Lcom/techno/technoui/themes/honeycomb/H32R;->d(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    move-result-object v3
    invoke-virtual { v0, v3 }, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V
  .line 299
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;
    const/high16 v4, 0x42c20000
    invoke-static { v1, v4 }, Lcom/techno/technoui/themes/honeycomb/H32R;->dp(Landroid/content/Context;F)I
    move-result v4
    const/high16 v5, 0x3f800000
    invoke-static { v1, v5 }, Lcom/techno/technoui/themes/honeycomb/H32R;->dp(Landroid/content/Context;F)I
    move-result v5
    invoke-direct { v3, v4, v5, v9 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V
  .line 300
    const/high16 v4, 0x41800000
    invoke-static { v1, v4 }, Lcom/techno/technoui/themes/honeycomb/H32R;->dp(Landroid/content/Context;F)I
    move-result v4
    iput v4, v3, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I
  .line 301
    const/high16 v4, 0x42740000
    invoke-static { v1, v4 }, Lcom/techno/technoui/themes/honeycomb/H32R;->dp(Landroid/content/Context;F)I
    move-result v4
    iput v4, v3, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I
  .line 302
    invoke-virtual { v2, v0, v3 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 303
    new-instance v3, Landroid/widget/TextView;
    invoke-direct { v3, v1 }, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
  .line 304
    const/4 v0, 0
    aget-object v0, p1, v0
    check-cast v0, Ljava/lang/CharSequence;
    invoke-virtual { v3, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 305
    const/high16 v0, 0x41900000
    invoke-virtual { v3, v0 }, Landroid/widget/TextView;->setTextSize(F)V
  .line 306
    const/4 v0, -1
    invoke-virtual { v3, v0 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 307
    invoke-virtual { v3, v6 }, Landroid/widget/TextView;->setSingleLine(Z)V
  .line 308
    sget-object v0, Landroid/text/TextUtils$TruncateAt;->MARQUEE:Landroid/text/TextUtils$TruncateAt;
    invoke-virtual { v3, v0 }, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V
  .line 309
    invoke-virtual { v3, v6 }, Landroid/widget/TextView;->setHorizontallyScrolling(Z)V
  .line 310
    invoke-virtual { v3, v6 }, Landroid/widget/TextView;->setSelected(Z)V
  .line 311
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;
    const/high16 v4, 0x42c20000
    invoke-static { v1, v4 }, Lcom/techno/technoui/themes/honeycomb/H32R;->dp(Landroid/content/Context;F)I
    move-result v4
    invoke-direct { v0, v4, v8, v9 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V
  .line 312
    const/high16 v4, 0x41800000
    invoke-static { v1, v4 }, Lcom/techno/technoui/themes/honeycomb/H32R;->dp(Landroid/content/Context;F)I
    move-result v4
    iput v4, v0, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I
  .line 313
    const/high16 v4, 0x42000000
    invoke-static { v1, v4 }, Lcom/techno/technoui/themes/honeycomb/H32R;->dp(Landroid/content/Context;F)I
    move-result v4
    iput v4, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I
  .line 314
    invoke-virtual { v2, v3, v0 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 315
    invoke-static { v1, v10 }, Lcom/techno/technoui/themes/honeycomb/H32R;->dp(Landroid/content/Context;F)I
    move-result v0
    invoke-virtual { v2, v0 }, Landroid/widget/FrameLayout;->setMinimumHeight(I)V
  .line 316
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;
    const/high16 v3, 0x43b20000
    invoke-static { v1, v3 }, Lcom/techno/technoui/themes/honeycomb/H32R;->dp(Landroid/content/Context;F)I
    move-result v1
    invoke-direct { v0, v1, v8 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v2, v0 }, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  .line 317
    const/4 v0, 2
    aget-object v0, p1, v0
    invoke-virtual { v2, v0 }, Landroid/widget/FrameLayout;->setTag(Ljava/lang/Object;)V
  .line 318
    new-instance v0, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents$8;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents$8;-><init>(Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;)V
    invoke-virtual { v2, v0 }, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 329
    return-object v2
.end method

.method load()V
  .registers 4
  .prologue
  .line 205
    iget v0, p0, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;->token:I
    add-int/lit8 v0, v0, 1
    iput v0, p0, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;->token:I
  .line 206
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;->items:Landroid/widget/LinearLayout;
    invoke-virtual { v1 }, Landroid/widget/LinearLayout;->removeAllViews()V
  .line 207
    new-instance v1, Ljava/lang/Thread;
    new-instance v2, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents$6;
    invoke-direct { v2, p0, v0 }, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents$6;-><init>(Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;I)V
    invoke-direct { v1, v2 }, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V
  .line 259
    invoke-virtual { v1 }, Ljava/lang/Thread;->start()V
  .line 260
    return-void
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 7
  .prologue
    const/4 v0, 1
  .line 192
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getActionMasked()I
    move-result v1
    if-nez v1, :L2
  .line 193
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v1
  .line 194
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v2
  .line 195
    iget-object v3, p0, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;->svc:Landroid/accessibilityservice/AccessibilityService;
    const/high16 v4, 0x43b20000
    invoke-static { v3, v4 }, Lcom/techno/technoui/themes/honeycomb/H32R;->dp(Landroid/content/Context;F)I
    move-result v3
    int-to-float v3, v3
    iget v4, p0, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;->scale:F
    mul-float/2addr v3, v4
    cmpl-float v1, v1, v3
    if-gtz v1, :L0
    const/4 v1, 0
    cmpg-float v1, v2, v1
    if-gez v1, :L2
  :L0
  .line 196
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;->hide(Z)V
  :L1
  .line 200
    return v0
  :L2
    const/4 v0, 0
    goto :L1
.end method

.method public show()V
  .catch Ljava/lang/Throwable; { :L2 .. :L3 } :L4
  .registers 11
  .prologue
    const-wide/16 v8, 136
    const/4 v2, 1
    const/4 v1, -1
    const/4 v6, 0
  .line 104
    iget-boolean v0, p0, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;->added:Z
    if-eqz v0, :L1
  :L0
  .line 140
    return-void
  :L1
  .line 107
    iput-boolean v2, p0, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;->added:Z
  .line 108
    iput-boolean v2, p0, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;->open:Z
  .line 109
    new-instance v0, Landroid/view/WindowManager$LayoutParams;
    const/16 v3, 2032
    const v4, 16778024
    const/4 v5, -3
    move v2, v1
    invoke-direct/range { v0 .. v5 }, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V
  .line 110
    const/16 v1, 51
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I
  .line 111
    const-string v1, "H32RecentsPanel"
    invoke-virtual { v0, v1 }, Landroid/view/WindowManager$LayoutParams;->setTitle(Ljava/lang/CharSequence;)V
  :L2
  .line 113
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;->wm:Landroid/view/WindowManager;
    invoke-interface { v1, p0, v0 }, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  :L3
  .line 119
    new-instance v0, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents$2;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents$2;-><init>(Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;)V
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;->post(Ljava/lang/Runnable;)Z
  .line 125
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;->container:Landroid/widget/FrameLayout;
    const/high16 v1, 0x43480000
    invoke-virtual { v0, v1 }, Landroid/widget/FrameLayout;->setTranslationY(F)V
  .line 126
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;->container:Landroid/widget/FrameLayout;
    invoke-virtual { v0, v6 }, Landroid/widget/FrameLayout;->setAlpha(F)V
  .line 127
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;->container:Landroid/widget/FrameLayout;
    invoke-virtual { v0 }, Landroid/widget/FrameLayout;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0, v6 }, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    const/high16 v1, 0x3f800000
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0, v8, v9 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    new-instance v1, Landroid/view/animation/DecelerateInterpolator;
    const/high16 v2, 0x40200000
    invoke-direct { v1, v2 }, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;
  .line 128
    const/4 v0, 2
    new-array v0, v0, [I
    fill-array-data v0, :L5
    invoke-static { v0 }, Landroid/animation/ValueAnimator;->ofInt([I)Landroid/animation/ValueAnimator;
    move-result-object v0
  .line 129
    invoke-virtual { v0, v8, v9 }, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;
  .line 130
    new-instance v1, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents$3;
    invoke-direct { v1, p0 }, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents$3;-><init>(Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;)V
    invoke-virtual { v0, v1 }, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
  .line 138
    invoke-virtual { v0 }, Landroid/animation/ValueAnimator;->start()V
  .line 139
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;->load()V
    goto :L0
  :L4
  .line 114
    move-exception v0
  .line 115
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;->added:Z
    goto :L0
  .line 128
  :L5
  .array-data 4
    0x0
    0xff
  .end array-data
.end method

.method thumbDrawable(Ljava/lang/Object;II)Landroid/graphics/drawable/Drawable;
  .registers 14
  .prologue
    const/4 v7, 0
    const/high16 v8, 0x41400000
    const/4 v1, 0
    const/high16 v9, 0x41000000
  .line 334
    instance-of v0, p1, Landroid/graphics/Bitmap;
    if-eqz v0, :L3
    check-cast p1, Landroid/graphics/Bitmap;
  :L0
  .line 335
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;->svc:Landroid/accessibilityservice/AccessibilityService;
    const-string v2, "recents_thumbnail_bg"
    invoke-static { v0, v2 }, Lcom/techno/technoui/themes/honeycomb/H32R;->d(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    move-result-object v2
  .line 336
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;->svc:Landroid/accessibilityservice/AccessibilityService;
    const/high16 v3, 0x41700000
    invoke-static { v0, v3 }, Lcom/techno/technoui/themes/honeycomb/H32R;->dp(Landroid/content/Context;F)I
    move-result v4
  .line 338
    add-int v0, p2, v4
    add-int v3, p3, v4
    sget-object v5, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;
    invoke-static { v0, v3, v5 }, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;
    move-result-object v6
  .line 339
    new-instance v0, Landroid/graphics/Canvas;
    invoke-direct { v0, v6 }, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V
  .line 340
    if-eqz v2, :L1
  .line 341
    add-int v3, p2, v4
    add-int v5, p3, v4
    invoke-virtual { v2, v7, v7, v3, v5 }, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V
  .line 342
    invoke-virtual { v2, v0 }, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V
  :L1
  .line 344
    if-eqz p1, :L4
  .line 345
    new-instance v2, Landroid/graphics/Rect;
    iget-object v3, p0, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-static { v3, v9 }, Lcom/techno/technoui/themes/honeycomb/H32R;->dp(Landroid/content/Context;F)I
    move-result v3
    add-int v5, p2, v4
    iget-object v7, p0, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-static { v7, v8 }, Lcom/techno/technoui/themes/honeycomb/H32R;->dp(Landroid/content/Context;F)I
    move-result v7
    sub-int/2addr v5, v7
    add-int v7, p3, v4
    iget-object v8, p0, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-static { v8, v9 }, Lcom/techno/technoui/themes/honeycomb/H32R;->dp(Landroid/content/Context;F)I
    move-result v8
    sub-int/2addr v7, v8
    invoke-direct { v2, v4, v3, v5, v7 }, Landroid/graphics/Rect;-><init>(IIII)V
  .line 346
    invoke-virtual { v0, p1, v1, v2, v1 }, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V
  :L2
  .line 352
    new-instance v0, Landroid/graphics/drawable/BitmapDrawable;
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-virtual { v1 }, Landroid/accessibilityservice/AccessibilityService;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    invoke-direct { v0, v1, v6 }, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V
    return-object v0
  :L3
    move-object p1, v1
  .line 334
    goto :L0
  :L4
  .line 348
    new-instance v5, Landroid/graphics/Paint;
    invoke-direct { v5 }, Landroid/graphics/Paint;-><init>()V
  .line 349
    const v1, -14671840
    invoke-virtual { v5, v1 }, Landroid/graphics/Paint;->setColor(I)V
  .line 350
    int-to-float v1, v4
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-static { v2, v9 }, Lcom/techno/technoui/themes/honeycomb/H32R;->dp(Landroid/content/Context;F)I
    move-result v2
    int-to-float v2, v2
    add-int v3, p2, v4
    iget-object v7, p0, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-static { v7, v8 }, Lcom/techno/technoui/themes/honeycomb/H32R;->dp(Landroid/content/Context;F)I
    move-result v7
    sub-int/2addr v3, v7
    int-to-float v3, v3
    add-int/2addr v4, p3
    iget-object v7, p0, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-static { v7, v9 }, Lcom/techno/technoui/themes/honeycomb/H32R;->dp(Landroid/content/Context;F)I
    move-result v7
    sub-int/2addr v4, v7
    int-to-float v4, v4
    invoke-virtual/range { v0 .. v5 }, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V
    goto :L2
.end method
