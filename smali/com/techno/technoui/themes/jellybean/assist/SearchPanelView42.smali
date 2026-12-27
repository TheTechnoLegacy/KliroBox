.class public Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42;
.super Landroid/widget/FrameLayout;
.source "SearchPanelView42.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42$GlowPadTriggerListener;
  }
.end annotation

.field private final static ASSIST_ICON_METADATA_NAME:Ljava/lang/String; = "com.android.systemui.action_assist_icon"

.field final static DEBUG:Z = false

.field private final static SEARCH_PANEL_HOLD_DURATION:I = 0

.field final static TAG:Ljava/lang/String; = "SearchPanelView"

.field private mBar:Lcom/techno/technoui/themes/common/assist/AssistBar;

.field private final mContext:Landroid/content/Context;

.field private mGlowPadView:Lcom/techno/technoui/themes/jellybean/glowpad/GlowPad42;

.field final mGlowPadViewListener:Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42$GlowPadTriggerListener;

.field private final mPreDrawListener:Landroid/view/ViewTreeObserver$OnPreDrawListener;

.field private mSearchTargetsContainer:Landroid/view/View;

.field private mShowing:Z

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 4
  .prologue
  .line 40
    const/4 v0, 0
    invoke-direct { p0, p1, p2, v0 }, Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .line 41
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .registers 5
  .prologue
  .line 44
    invoke-direct { p0, p1, p2, p3 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .line 99
    new-instance v0, Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42$GlowPadTriggerListener;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42$GlowPadTriggerListener;-><init>(Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42;->mGlowPadViewListener:Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42$GlowPadTriggerListener;
  .line 148
    new-instance v0, Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42$2;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42$2;-><init>(Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42;->mPreDrawListener:Landroid/view/ViewTreeObserver$OnPreDrawListener;
  .line 45
    iput-object p1, p0, Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42;->mContext:Landroid/content/Context;
  .line 47
    return-void
.end method

.method static synthetic access$000(Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42;)Lcom/techno/technoui/themes/common/assist/AssistBar;
  .registers 2
  .prologue
  .line 26
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42;->mBar:Lcom/techno/technoui/themes/common/assist/AssistBar;
    return-object v0
.end method

.method static synthetic access$100(Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42;)Lcom/techno/technoui/themes/jellybean/glowpad/GlowPad42;
  .registers 2
  .prologue
  .line 26
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42;->mGlowPadView:Lcom/techno/technoui/themes/jellybean/glowpad/GlowPad42;
    return-object v0
.end method

.method static synthetic access$200(Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42;)V
  .registers 1
  .prologue
  .line 26
    invoke-direct { p0 }, Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42;->startAssistActivity()V
    return-void
.end method

.method static synthetic access$300(Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42;)V
  .registers 1
  .prologue
  .line 26
    invoke-direct { p0 }, Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42;->vibrate()V
    return-void
.end method

.method private createLayoutTransitioner()Landroid/animation/LayoutTransition;
  .registers 5
  .prologue
  .line 236
    new-instance v0, Landroid/animation/LayoutTransition;
    invoke-direct { v0 }, Landroid/animation/LayoutTransition;-><init>()V
  .line 237
    const-wide/16 v2, 200
    invoke-virtual { v0, v2, v3 }, Landroid/animation/LayoutTransition;->setDuration(J)V
  .line 238
    const/4 v1, 1
    const-wide/16 v2, 0
    invoke-virtual { v0, v1, v2, v3 }, Landroid/animation/LayoutTransition;->setStartDelay(IJ)V
  .line 239
    const/4 v1, 3
    const/4 v2, 0
    invoke-virtual { v0, v1, v2 }, Landroid/animation/LayoutTransition;->setAnimator(ILandroid/animation/Animator;)V
  .line 240
    return-object v0
.end method

.method private maybeSwapSearchIcon()V
  .registers 7
  .prologue
  .line 121
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42;->mContext:Landroid/content/Context;
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/assist/AssistIntent;->get(Landroid/content/Context;)Landroid/content/Intent;
    move-result-object v0
  .line 122
    if-eqz v0, :L0
  .line 123
    invoke-virtual { v0 }, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;
    move-result-object v0
  .line 124
    if-eqz v0, :L0
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42;->mGlowPadView:Lcom/techno/technoui/themes/jellybean/glowpad/GlowPad42;
    const-string v2, "com.android.systemui.action_assist_icon"
  .line 126
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42;->getContext()Landroid/content/Context;
    move-result-object v3
    const-string v4, "drawable"
    const-string v5, "i42_ic_action_assist_generic"
    invoke-static { v3, v4, v5 }, Lcom/techno/technoui/themes/common/util/KP;->r(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    move-result v3
  .line 124
    invoke-virtual { v1, v0, v2, v3 }, Lcom/techno/technoui/themes/jellybean/glowpad/GlowPad42;->replaceTargetDrawablesIfPresent(Landroid/content/ComponentName;Ljava/lang/String;I)Z
    move-result v0
    if-nez v0, :L0
  :L0
  .line 130
    return-void
.end method

.method private pointInside(IILandroid/view/View;)Z
  .registers 8
  .prologue
  .line 133
    invoke-virtual { p3 }, Landroid/view/View;->getLeft()I
    move-result v0
  .line 134
    invoke-virtual { p3 }, Landroid/view/View;->getRight()I
    move-result v1
  .line 135
    invoke-virtual { p3 }, Landroid/view/View;->getTop()I
    move-result v2
  .line 136
    invoke-virtual { p3 }, Landroid/view/View;->getBottom()I
    move-result v3
  .line 137
    if-lt p1, v0, :L1
    if-ge p1, v1, :L1
    if-lt p2, v2, :L1
    if-ge p2, v3, :L1
    const/4 v0, 1
  :L0
    return v0
  :L1
    const/4 v0, 0
    goto :L0
.end method

.method private startAssistActivity()V
  .catch Landroid/content/ActivityNotFoundException; { :L1 .. :L2 } :L3
  .registers 7
  .prologue
  .line 53
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42;->mBar:Lcom/techno/technoui/themes/common/assist/AssistBar;
    const/4 v1, 0
    invoke-interface { v0, v1 }, Lcom/techno/technoui/themes/common/assist/AssistBar;->animateCollapsePanels(I)V
  .line 56
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42;->mContext:Landroid/content/Context;
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/assist/AssistIntent;->get(Landroid/content/Context;)Landroid/content/Intent;
    move-result-object v0
  .line 57
    if-nez v0, :L1
  :L0
  .line 70
    return-void
  :L1
  .line 60
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42;->mContext:Landroid/content/Context;
  .line 61
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42;->getContext()Landroid/content/Context;
    move-result-object v2
    const-string v3, "anim"
    const-string v4, "as42_search_launch_enter"
    invoke-static { v2, v3, v4 }, Lcom/techno/technoui/themes/common/util/KP;->r(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    move-result v2
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42;->getContext()Landroid/content/Context;
    move-result-object v3
    const-string v4, "anim"
    const-string v5, "as42_search_launch_exit"
    invoke-static { v3, v4, v5 }, Lcom/techno/technoui/themes/common/util/KP;->r(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    move-result v3
  .line 60
    invoke-static { v1, v2, v3 }, Landroid/app/ActivityOptions;->makeCustomAnimation(Landroid/content/Context;II)Landroid/app/ActivityOptions;
    move-result-object v1
  .line 62
    const/high16 v2, 0x10000000
    invoke-virtual { v0, v2 }, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;
  .line 63
    iget-object v2, p0, Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42;->mContext:Landroid/content/Context;
    invoke-virtual { v1 }, Landroid/app/ActivityOptions;->toBundle()Landroid/os/Bundle;
    move-result-object v1
    invoke-virtual { v2, v0, v1 }, Landroid/content/Context;->startActivity(Landroid/content/Intent;Landroid/os/Bundle;)V
  .line 64
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42;->onAnimationStarted()V
  :L2
    goto :L0
  :L3
  .line 65
    move-exception v1
  .line 66
    const-string v1, "SearchPanelView"
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v3, "Activity not found for "
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v0 }, Landroid/content/Intent;->getAction()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v2, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { v1, v0 }, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
  .line 67
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42;->onAnimationStarted()V
    goto :L0
.end method

.method private vibrate()V
  .registers 6
  .prologue
  .line 157
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42;->getContext()Landroid/content/Context;
    move-result-object v0
  .line 158
    invoke-virtual { v0 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v1
    const-string v2, "haptic_feedback_enabled"
    const/4 v3, 1
    invoke-static { v1, v2, v3 }, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I
    move-result v1
    if-eqz v1, :L0
  .line 159
    invoke-virtual { v0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v1
  .line 160
    const-string v2, "vibrator"
    invoke-virtual { v0, v2 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/os/Vibrator;
  .line 161
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42;->getContext()Landroid/content/Context;
    move-result-object v2
    const-string v3, "integer"
    const-string v4, "as42_config_search_panel_view_vibration_duration"
    invoke-static { v2, v3, v4 }, Lcom/techno/technoui/themes/common/util/KP;->r(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    move-result v2
    invoke-virtual { v1, v2 }, Landroid/content/res/Resources;->getInteger(I)I
    move-result v1
    int-to-long v2, v1
    invoke-virtual { v0, v2, v3 }, Landroid/os/Vibrator;->vibrate(J)V
  :L0
  .line 163
    return-void
.end method

.method public dispatchHoverEvent(Landroid/view/MotionEvent;)Z
  .registers 5
  .prologue
  .line 214
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v0
    float-to-int v0, v0
  .line 215
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v1
    float-to-int v1, v1
  .line 216
    if-ltz v0, :L1
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42;->getWidth()I
    move-result v2
    if-ge v0, v2, :L1
    if-ltz v1, :L1
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42;->getHeight()I
    move-result v0
    if-ge v1, v0, :L1
  .line 217
    invoke-super { p0, p1 }, Landroid/widget/FrameLayout;->dispatchHoverEvent(Landroid/view/MotionEvent;)Z
    move-result v0
  :L0
  .line 219
    return v0
  :L1
    const/4 v0, 1
    goto :L0
.end method

.method public hide(Z)V
  .registers 4
  .prologue
  .line 191
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42;->mBar:Lcom/techno/technoui/themes/common/assist/AssistBar;
    if-eqz v0, :L1
  .line 193
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42;->mBar:Lcom/techno/technoui/themes/common/assist/AssistBar;
    const/4 v1, 1
    invoke-interface { v0, v1 }, Lcom/techno/technoui/themes/common/assist/AssistBar;->animateCollapsePanels(I)V
  :L0
  .line 197
    return-void
  :L1
  .line 195
    const/4 v0, 4
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42;->setVisibility(I)V
    goto :L0
.end method

.method public isAssistantAvailable()Z
  .registers 2
  .prologue
  .line 244
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42;->mContext:Landroid/content/Context;
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/assist/AssistIntent;->get(Landroid/content/Context;)Landroid/content/Intent;
    move-result-object v0
    if-eqz v0, :L1
    const/4 v0, 1
  :L0
    return v0
  :L1
    const/4 v0, 0
    goto :L0
.end method

.method public isInContentArea(II)Z
  .registers 4
  .prologue
  .line 141
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42;->mSearchTargetsContainer:Landroid/view/View;
    invoke-direct { p0, p1, p2, v0 }, Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42;->pointInside(IILandroid/view/View;)Z
    move-result v0
    if-eqz v0, :L1
  .line 142
    const/4 v0, 1
  :L0
  .line 144
    return v0
  :L1
    const/4 v0, 0
    goto :L0
.end method

.method public isShowing()Z
  .registers 2
  .prologue
  .line 227
    iget-boolean v0, p0, Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42;->mShowing:Z
    return v0
.end method

.method public onAnimationStarted()V
  .registers 5
  .prologue
  .line 102
    new-instance v0, Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42$1;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42$1;-><init>(Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42;)V
    const-wide/16 v2, 0
    invoke-virtual { p0, v0, v2, v3 }, Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42;->postDelayed(Ljava/lang/Runnable;J)Z
  .line 108
    return-void
.end method

.method protected onFinishInflate()V
  .registers 4
  .prologue
  .line 112
    invoke-super { p0 }, Landroid/widget/FrameLayout;->onFinishInflate()V
  .line 113
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42;->mContext:Landroid/content/Context;
    const-string v1, "layout_inflater"
    invoke-virtual { v0, v1 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
  .line 114
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v1, "id"
    const-string v2, "search_panel_container"
    invoke-static { v0, v1, v2 }, Lcom/techno/technoui/themes/common/util/KP;->r(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42;->findViewById(I)Landroid/view/View;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42;->mSearchTargetsContainer:Landroid/view/View;
  .line 116
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v1, "id"
    const-string v2, "glow_pad_view"
    invoke-static { v0, v1, v2 }, Lcom/techno/technoui/themes/common/util/KP;->r(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/jellybean/glowpad/GlowPad42;
    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42;->mGlowPadView:Lcom/techno/technoui/themes/jellybean/glowpad/GlowPad42;
  .line 117
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42;->mGlowPadView:Lcom/techno/technoui/themes/jellybean/glowpad/GlowPad42;
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42;->mGlowPadViewListener:Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42$GlowPadTriggerListener;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/jellybean/glowpad/GlowPad42;->setOnTriggerListener(Lcom/techno/technoui/themes/jellybean/glowpad/GlowPad42$OnTriggerListener;)V
  .line 118
    return-void
.end method

.method protected onLayout(ZIIII)V
  .registers 6
  .prologue
  .line 205
    invoke-super/range { p0 .. p5 }, Landroid/widget/FrameLayout;->onLayout(ZIIII)V
  .line 207
    return-void
.end method

.method public setBar(Lcom/techno/technoui/themes/common/assist/AssistBar;)V
  .registers 2
  .prologue
  .line 231
    iput-object p1, p0, Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42;->mBar:Lcom/techno/technoui/themes/common/assist/AssistBar;
  .line 232
    return-void
.end method

.method public show(ZZ)V
  .registers 6
  .prologue
    const/4 v2, 1
  .line 166
    if-nez p1, :L1
  .line 167
    if-eqz p2, :L4
    invoke-direct { p0 }, Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42;->createLayoutTransitioner()Landroid/animation/LayoutTransition;
    move-result-object v0
    move-object v1, v0
  :L0
  .line 168
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42;->mSearchTargetsContainer:Landroid/view/View;
    check-cast v0, Landroid/view/ViewGroup;
    invoke-virtual { v0, v1 }, Landroid/view/ViewGroup;->setLayoutTransition(Landroid/animation/LayoutTransition;)V
  :L1
  .line 170
    iput-boolean p1, p0, Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42;->mShowing:Z
  .line 171
    if-eqz p1, :L5
  .line 172
    invoke-direct { p0 }, Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42;->maybeSwapSearchIcon()V
  .line 173
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42;->getVisibility()I
    move-result v0
    if-eqz v0, :L2
  .line 174
    const/4 v0, 0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42;->setVisibility(I)V
  .line 177
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42;->mGlowPadView:Lcom/techno/technoui/themes/jellybean/glowpad/GlowPad42;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/jellybean/glowpad/GlowPad42;->suspendAnimations()V
  .line 178
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42;->mGlowPadView:Lcom/techno/technoui/themes/jellybean/glowpad/GlowPad42;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/jellybean/glowpad/GlowPad42;->ping()V
  .line 179
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42;->getViewTreeObserver()Landroid/view/ViewTreeObserver;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42;->mPreDrawListener:Landroid/view/ViewTreeObserver$OnPreDrawListener;
    invoke-virtual { v0, v1 }, Landroid/view/ViewTreeObserver;->addOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V
  .line 180
    invoke-direct { p0 }, Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42;->vibrate()V
  :L2
  .line 182
    invoke-virtual { p0, v2 }, Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42;->setFocusable(Z)V
  .line 183
    invoke-virtual { p0, v2 }, Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42;->setFocusableInTouchMode(Z)V
  .line 184
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42;->requestFocus()Z
  :L3
  .line 188
    return-void
  :L4
  .line 167
    const/4 v0, 0
    move-object v1, v0
    goto :L0
  :L5
  .line 186
    const/4 v0, 4
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/jellybean/assist/SearchPanelView42;->setVisibility(I)V
    goto :L3
.end method
