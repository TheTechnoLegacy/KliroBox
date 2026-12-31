.class public Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationsQuickSettingsContainer;
.super Landroid/widget/FrameLayout;
.implements Landroid/view/ViewStub$OnInflateListener;
.source "NotificationsQuickSettingsContainer.java"

.field private mInflated:Z

.field private mKeyguardStatusBar:Landroid/view/View;

.field private mScrollView:Landroid/view/View;

.field private mStackScroller:Landroid/view/View;

.field private mUserSwitcher:Landroid/view/View;

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 3
  .prologue
  .line 43
    invoke-direct { p0, p1, p2 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 44
    return-void
.end method

.method protected drawChild(Landroid/graphics/Canvas;Landroid/view/View;J)Z
  .registers 10
  .prologue
    const/4 v1, 1
    const/4 v2, 0
  .line 65
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationsQuickSettingsContainer;->mInflated:Z
    if-eqz v0, :L3
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationsQuickSettingsContainer;->mUserSwitcher:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->getVisibility()I
    move-result v0
    if-nez v0, :L3
    move v0, v1
  :L0
  .line 66
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationsQuickSettingsContainer;->mKeyguardStatusBar:Landroid/view/View;
    invoke-virtual { v3 }, Landroid/view/View;->getVisibility()I
    move-result v3
    if-nez v3, :L4
  :L1
  .line 70
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationsQuickSettingsContainer;->mScrollView:Landroid/view/View;
    if-ne p2, v2, :L5
  .line 71
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationsQuickSettingsContainer;->mStackScroller:Landroid/view/View;
    invoke-super { p0, p1, v0, p3, p4 }, Landroid/widget/FrameLayout;->drawChild(Landroid/graphics/Canvas;Landroid/view/View;J)Z
    move-result v0
  :L2
  .line 90
    return v0
  :L3
    move v0, v2
  .line 65
    goto :L0
  :L4
    move v1, v2
  .line 66
    goto :L1
  :L5
  .line 72
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationsQuickSettingsContainer;->mStackScroller:Landroid/view/View;
    if-ne p2, v2, :L10
  .line 74
    if-eqz v0, :L7
    if-eqz v1, :L7
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationsQuickSettingsContainer;->mUserSwitcher:Landroid/view/View;
  :L6
  .line 73
    invoke-super { p0, p1, v0, p3, p4 }, Landroid/widget/FrameLayout;->drawChild(Landroid/graphics/Canvas;Landroid/view/View;J)Z
    move-result v0
    goto :L2
  :L7
  .line 75
    if-eqz v1, :L8
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationsQuickSettingsContainer;->mKeyguardStatusBar:Landroid/view/View;
    goto :L6
  :L8
  .line 76
    if-eqz v0, :L9
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationsQuickSettingsContainer;->mUserSwitcher:Landroid/view/View;
    goto :L6
  :L9
  .line 77
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationsQuickSettingsContainer;->mScrollView:Landroid/view/View;
    goto :L6
  :L10
  .line 79
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationsQuickSettingsContainer;->mUserSwitcher:Landroid/view/View;
    if-ne p2, v2, :L13
  .line 81
    if-eqz v0, :L12
    if-eqz v1, :L12
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationsQuickSettingsContainer;->mKeyguardStatusBar:Landroid/view/View;
  :L11
  .line 80
    invoke-super { p0, p1, v0, p3, p4 }, Landroid/widget/FrameLayout;->drawChild(Landroid/graphics/Canvas;Landroid/view/View;J)Z
    move-result v0
    goto :L2
  :L12
  .line 82
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationsQuickSettingsContainer;->mScrollView:Landroid/view/View;
    goto :L11
  :L13
  .line 84
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationsQuickSettingsContainer;->mKeyguardStatusBar:Landroid/view/View;
    if-ne p2, v2, :L16
  .line 86
    if-eqz v0, :L15
    if-eqz v1, :L15
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationsQuickSettingsContainer;->mScrollView:Landroid/view/View;
  :L14
  .line 85
    invoke-super { p0, p1, v0, p3, p4 }, Landroid/widget/FrameLayout;->drawChild(Landroid/graphics/Canvas;Landroid/view/View;J)Z
    move-result v0
    goto :L2
  :L15
  .line 87
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationsQuickSettingsContainer;->mScrollView:Landroid/view/View;
    goto :L14
  :L16
  .line 90
    invoke-super { p0, p1, p2, p3, p4 }, Landroid/widget/FrameLayout;->drawChild(Landroid/graphics/Canvas;Landroid/view/View;J)Z
    move-result v0
    goto :L2
.end method

.method public onApplyWindowInsets(Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
  .registers 4
  .prologue
    const/4 v1, 0
  .line 59
    invoke-virtual { p1 }, Landroid/view/WindowInsets;->getSystemWindowInsetBottom()I
    move-result v0
    invoke-virtual { p0, v1, v1, v1, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationsQuickSettingsContainer;->setPadding(IIII)V
  .line 60
    return-object p1
.end method

.method protected onFinishInflate()V
  .registers 2
  .prologue
  .line 48
    invoke-super { p0 }, Landroid/widget/FrameLayout;->onFinishInflate()V
  .line 49
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$id;->scroll_view:I
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationsQuickSettingsContainer;->findViewById(I)Landroid/view/View;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationsQuickSettingsContainer;->mScrollView:Landroid/view/View;
  .line 50
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$id;->notification_stack_scroller:I
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationsQuickSettingsContainer;->findViewById(I)Landroid/view/View;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationsQuickSettingsContainer;->mStackScroller:Landroid/view/View;
  .line 51
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$id;->keyguard_header:I
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationsQuickSettingsContainer;->findViewById(I)Landroid/view/View;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationsQuickSettingsContainer;->mKeyguardStatusBar:Landroid/view/View;
  .line 52
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$id;->keyguard_user_switcher:I
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationsQuickSettingsContainer;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/view/ViewStub;
  .line 53
    if-eqz v0, :L0
    invoke-virtual { v0, p0 }, Landroid/view/ViewStub;->setOnInflateListener(Landroid/view/ViewStub$OnInflateListener;)V
  :L0
  .line 54
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationsQuickSettingsContainer;->mUserSwitcher:Landroid/view/View;
  .line 55
    return-void
.end method

.method public onInflate(Landroid/view/ViewStub;Landroid/view/View;)V
  .registers 4
  .prologue
  .line 96
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationsQuickSettingsContainer;->mUserSwitcher:Landroid/view/View;
    if-ne p1, v0, :L0
  .line 97
    iput-object p2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationsQuickSettingsContainer;->mUserSwitcher:Landroid/view/View;
  .line 98
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/NotificationsQuickSettingsContainer;->mInflated:Z
  :L0
  .line 100
    return-void
.end method
