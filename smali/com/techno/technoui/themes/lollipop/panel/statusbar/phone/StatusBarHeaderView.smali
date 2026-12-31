.class public Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;
.super Landroid/widget/RelativeLayout;
.implements Landroid/view/View$OnClickListener;
.implements Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/BatteryController$BatteryStateChangeCallback;
.implements Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/NextAlarmController$NextAlarmChangeCallback;
.source "StatusBarHeaderView.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;
  }
.end annotation

.field private mActivityStarter:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/ActivityStarter;

.field private mAlarmShowing:Z

.field private mAlarmStatus:Landroid/widget/TextView;

.field private mAmPm:Landroid/widget/TextView;

.field private mAvatarCollapsedScaleFactor:F

.field private mBatteryController:Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/BatteryController;

.field private mBatteryLevel:Landroid/widget/TextView;

.field private mCaptureValues:Z

.field private final mClipBounds:Landroid/graphics/Rect;

.field private mClock:Landroid/view/View;

.field private mClockCollapsedScaleFactor:F

.field private mClockCollapsedSize:I

.field private mClockExpandedSize:I

.field private mClockMarginBottomCollapsed:I

.field private mClockMarginBottomExpanded:I

.field private mCollapsedHeight:I

.field private final mCollapsedValues:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;

.field private mCurrentT:F

.field private final mCurrentValues:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;

.field private mDateCollapsed:Landroid/widget/TextView;

.field private mDateExpanded:Landroid/widget/TextView;

.field private mDateGroup:Landroid/view/View;

.field private mEmergencyCallsOnly:Landroid/widget/TextView;

.field private mExpanded:Z

.field private mExpandedHeight:I

.field private final mExpandedValues:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;

.field private mListening:Z

.field private mMultiUserAvatar:Landroid/widget/ImageView;

.field private mMultiUserCollapsedMargin:I

.field private mMultiUserExpandedMargin:I

.field private mMultiUserSwitch:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/MultiUserSwitch;

.field private mMultiUserSwitchWidthCollapsed:I

.field private mMultiUserSwitchWidthExpanded:I

.field private mNextAlarm:Landroid/app/AlarmManager$AlarmClockInfo;

.field private mNextAlarmController:Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/NextAlarmController;

.field private mQSPanel:Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;

.field private mQsDetailHeader:Landroid/view/View;

.field private mQsDetailHeaderProgress:Landroid/widget/ImageView;

.field private mQsDetailHeaderSwitch:Landroid/widget/Switch;

.field private mQsDetailHeaderTitle:Landroid/widget/TextView;

.field private final mQsPanelCallback:Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$Callback;

.field private mSettingsButton:Landroid/view/View;

.field private mShowEmergencyCallsOnly:Z

.field private mShowingDetail:Z

.field private mSignalCluster:Landroid/view/View;

.field private mSignalClusterDetached:Z

.field private mSystemIcons:Landroid/widget/LinearLayout;

.field private mSystemIconsContainer:Landroid/view/ViewGroup;

.field private mSystemIconsSuperContainer:Landroid/view/View;

.field private mTime:Landroid/widget/TextView;

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 5
  .prologue
    const/4 v1, 0
  .line 126
    invoke-direct { p0, p1, p2 }, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 114
    new-instance v0, Landroid/graphics/Rect;
    invoke-direct { v0 }, Landroid/graphics/Rect;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mClipBounds:Landroid/graphics/Rect;
  .line 118
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;
    invoke-direct { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;-><init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$1;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mCollapsedValues:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;
  .line 119
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;
    invoke-direct { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;-><init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$1;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mExpandedValues:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;
  .line 120
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;
    invoke-direct { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;-><init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$1;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mCurrentValues:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;
  .line 694
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$4;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$4;-><init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mQsPanelCallback:Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$Callback;
  .line 127
    return-void
.end method

.method static synthetic access$100(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;F)V
  .registers 2
  .prologue
  .line 56
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->setClipping(F)V
    return-void
.end method

.method static synthetic access$1000(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;)Landroid/widget/ImageView;
  .registers 2
  .prologue
  .line 56
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mQsDetailHeaderProgress:Landroid/widget/ImageView;
    return-object v0
.end method

.method static synthetic access$1100(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;)Landroid/view/View;
  .registers 2
  .prologue
  .line 56
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mClock:Landroid/view/View;
    return-object v0
.end method

.method static synthetic access$1200(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;)Landroid/view/View;
  .registers 2
  .prologue
  .line 56
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mDateGroup:Landroid/view/View;
    return-object v0
.end method

.method static synthetic access$1300(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;)Z
  .registers 2
  .prologue
  .line 56
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mAlarmShowing:Z
    return v0
.end method

.method static synthetic access$1400(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;)Landroid/widget/TextView;
  .registers 2
  .prologue
  .line 56
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mAlarmStatus:Landroid/widget/TextView;
    return-object v0
.end method

.method static synthetic access$1500(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;)Landroid/view/View;
  .registers 2
  .prologue
  .line 56
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mQsDetailHeader:Landroid/view/View;
    return-object v0
.end method

.method static synthetic access$1602(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;Z)Z
  .registers 2
  .prologue
  .line 56
    iput-boolean p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mShowingDetail:Z
    return p1
.end method

.method static synthetic access$1700(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;)Landroid/widget/TextView;
  .registers 2
  .prologue
  .line 56
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mQsDetailHeaderTitle:Landroid/widget/TextView;
    return-object v0
.end method

.method static synthetic access$200(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;)Landroid/widget/TextView;
  .registers 2
  .prologue
  .line 56
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mTime:Landroid/widget/TextView;
    return-object v0
.end method

.method static synthetic access$300(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;)V
  .registers 1
  .prologue
  .line 56
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->updateAmPmTranslation()V
    return-void
.end method

.method static synthetic access$400(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;)Landroid/graphics/Rect;
  .registers 2
  .prologue
  .line 56
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mClipBounds:Landroid/graphics/Rect;
    return-object v0
.end method

.method static synthetic access$500(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;)Landroid/widget/ImageView;
  .registers 2
  .prologue
  .line 56
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mMultiUserAvatar:Landroid/widget/ImageView;
    return-object v0
.end method

.method static synthetic access$900(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;)Landroid/widget/Switch;
  .registers 2
  .prologue
  .line 56
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mQsDetailHeaderSwitch:Landroid/widget/Switch;
    return-object v0
.end method

.method private applyAlpha(Landroid/view/View;F)V
  .registers 5
  .prologue
  .line 580
    if-eqz p1, :L0
    invoke-virtual { p1 }, Landroid/view/View;->getVisibility()I
    move-result v0
    const/16 v1, 8
    if-ne v0, v1, :L1
  :L0
  .line 589
    return-void
  :L1
  .line 583
    const/4 v0, 0
    cmpl-float v0, p2, v0
    if-nez v0, :L2
  .line 584
    const/4 v0, 4
    invoke-virtual { p1, v0 }, Landroid/view/View;->setVisibility(I)V
    goto :L0
  :L2
  .line 586
    const/4 v0, 0
    invoke-virtual { p1, v0 }, Landroid/view/View;->setVisibility(I)V
  .line 587
    invoke-virtual { p1, p2 }, Landroid/view/View;->setAlpha(F)V
    goto :L0
.end method

.method private applyLayoutValues(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;)V
  .registers 7
  .prologue
    const/high16 v4, 0x3f800000
    const/4 v3, 0
  .line 592
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mTime:Landroid/widget/TextView;
    iget v1, p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;->timeScale:F
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setScaleX(F)V
  .line 593
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mTime:Landroid/widget/TextView;
    iget v1, p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;->timeScale:F
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setScaleY(F)V
  .line 594
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mClock:Landroid/view/View;
    iget v1, p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;->clockY:F
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mClock:Landroid/view/View;
    invoke-virtual { v2 }, Landroid/view/View;->getHeight()I
    move-result v2
    int-to-float v2, v2
    sub-float/2addr v1, v2
    invoke-virtual { v0, v1 }, Landroid/view/View;->setY(F)V
  .line 595
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mDateGroup:Landroid/view/View;
    iget v1, p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;->dateY:F
    invoke-virtual { v0, v1 }, Landroid/view/View;->setY(F)V
  .line 596
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mAlarmStatus:Landroid/widget/TextView;
    iget v1, p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;->dateY:F
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mAlarmStatus:Landroid/widget/TextView;
    invoke-virtual { v2 }, Landroid/widget/TextView;->getPaddingTop()I
    move-result v2
    int-to-float v2, v2
    sub-float/2addr v1, v2
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setY(F)V
  .line 597
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mMultiUserAvatar:Landroid/widget/ImageView;
    iget v1, p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;->avatarScale:F
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setScaleX(F)V
  .line 598
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mMultiUserAvatar:Landroid/widget/ImageView;
    iget v1, p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;->avatarScale:F
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setScaleY(F)V
  .line 599
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mMultiUserAvatar:Landroid/widget/ImageView;
    iget v1, p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;->avatarX:F
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mMultiUserSwitch:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/MultiUserSwitch;
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/MultiUserSwitch;->getLeft()I
    move-result v2
    int-to-float v2, v2
    sub-float/2addr v1, v2
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setX(F)V
  .line 600
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mMultiUserAvatar:Landroid/widget/ImageView;
    iget v1, p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;->avatarY:F
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mMultiUserSwitch:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/MultiUserSwitch;
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/MultiUserSwitch;->getTop()I
    move-result v2
    int-to-float v2, v2
    sub-float/2addr v1, v2
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setY(F)V
  .line 601
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->getLayoutDirection()I
    move-result v0
    if-nez v0, :L5
  .line 602
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mSystemIconsSuperContainer:Landroid/view/View;
    iget v1, p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;->batteryX:F
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mSystemIconsContainer:Landroid/view/ViewGroup;
    invoke-virtual { v2 }, Landroid/view/ViewGroup;->getRight()I
    move-result v2
    int-to-float v2, v2
    sub-float/2addr v1, v2
    invoke-virtual { v0, v1 }, Landroid/view/View;->setX(F)V
  :L0
  .line 606
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mSystemIconsSuperContainer:Landroid/view/View;
    iget v1, p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;->batteryY:F
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mSystemIconsContainer:Landroid/view/ViewGroup;
    invoke-virtual { v2 }, Landroid/view/ViewGroup;->getTop()I
    move-result v2
    int-to-float v2, v2
    sub-float/2addr v1, v2
    invoke-virtual { v0, v1 }, Landroid/view/View;->setY(F)V
  .line 607
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mSignalCluster:Landroid/view/View;
    if-eqz v0, :L7
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mExpanded:Z
    if-eqz v0, :L7
  .line 608
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->getLayoutDirection()I
    move-result v0
    if-nez v0, :L6
  .line 609
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mSignalCluster:Landroid/view/View;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mSystemIconsSuperContainer:Landroid/view/View;
    invoke-virtual { v1 }, Landroid/view/View;->getX()F
    move-result v1
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mSignalCluster:Landroid/view/View;
  .line 610
    invoke-virtual { v2 }, Landroid/view/View;->getWidth()I
    move-result v2
    int-to-float v2, v2
    sub-float/2addr v1, v2
  .line 609
    invoke-virtual { v0, v1 }, Landroid/view/View;->setX(F)V
  :L1
  .line 615
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mSignalCluster:Landroid/view/View;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mSystemIconsSuperContainer:Landroid/view/View;
  .line 616
    invoke-virtual { v1 }, Landroid/view/View;->getY()F
    move-result v1
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mSystemIconsSuperContainer:Landroid/view/View;
    invoke-virtual { v2 }, Landroid/view/View;->getHeight()I
    move-result v2
    div-int/lit8 v2, v2, 2
    int-to-float v2, v2
    add-float/2addr v1, v2
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mSignalCluster:Landroid/view/View;
  .line 617
    invoke-virtual { v2 }, Landroid/view/View;->getHeight()I
    move-result v2
    div-int/lit8 v2, v2, 2
    int-to-float v2, v2
    sub-float/2addr v1, v2
  .line 615
    invoke-virtual { v0, v1 }, Landroid/view/View;->setY(F)V
  :L2
  .line 622
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mSettingsButton:Landroid/view/View;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mSystemIconsSuperContainer:Landroid/view/View;
    invoke-virtual { v1 }, Landroid/view/View;->getTranslationY()F
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/view/View;->setTranslationY(F)V
  .line 623
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mSettingsButton:Landroid/view/View;
    iget v1, p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;->settingsTranslation:F
    invoke-virtual { v0, v1 }, Landroid/view/View;->setTranslationX(F)V
  .line 624
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mSettingsButton:Landroid/view/View;
    iget v1, p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;->settingsRotation:F
    invoke-virtual { v0, v1 }, Landroid/view/View;->setRotation(F)V
  .line 625
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mEmergencyCallsOnly:Landroid/widget/TextView;
    iget v1, p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;->emergencyCallsOnlyAlpha:F
    invoke-direct { p0, v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->applyAlpha(Landroid/view/View;F)V
  .line 626
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mShowingDetail:Z
    if-nez v0, :L3
  .line 628
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mAlarmStatus:Landroid/widget/TextView;
    iget v1, p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;->alarmStatusAlpha:F
    invoke-direct { p0, v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->applyAlpha(Landroid/view/View;F)V
  :L3
  .line 630
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mDateCollapsed:Landroid/widget/TextView;
    iget v1, p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;->dateCollapsedAlpha:F
    invoke-direct { p0, v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->applyAlpha(Landroid/view/View;F)V
  .line 631
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mDateExpanded:Landroid/widget/TextView;
    iget v1, p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;->dateExpandedAlpha:F
    invoke-direct { p0, v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->applyAlpha(Landroid/view/View;F)V
  .line 632
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mBatteryLevel:Landroid/widget/TextView;
    iget v1, p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;->batteryLevelAlpha:F
    invoke-direct { p0, v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->applyAlpha(Landroid/view/View;F)V
  .line 633
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mSettingsButton:Landroid/view/View;
    iget v1, p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;->settingsAlpha:F
    invoke-direct { p0, v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->applyAlpha(Landroid/view/View;F)V
  .line 634
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mSignalCluster:Landroid/view/View;
    iget v1, p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;->signalClusterAlpha:F
    invoke-direct { p0, v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->applyAlpha(Landroid/view/View;F)V
  .line 635
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mExpanded:Z
    if-nez v0, :L4
  .line 636
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mTime:Landroid/widget/TextView;
    invoke-virtual { v0, v4 }, Landroid/widget/TextView;->setScaleX(F)V
  .line 637
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mTime:Landroid/widget/TextView;
    invoke-virtual { v0, v4 }, Landroid/widget/TextView;->setScaleY(F)V
  :L4
  .line 639
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->updateAmPmTranslation()V
  .line 640
    return-void
  :L5
  .line 604
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mSystemIconsSuperContainer:Landroid/view/View;
    iget v1, p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;->batteryX:F
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mSystemIconsContainer:Landroid/view/ViewGroup;
    invoke-virtual { v2 }, Landroid/view/ViewGroup;->getLeft()I
    move-result v2
    int-to-float v2, v2
    sub-float/2addr v1, v2
    invoke-virtual { v0, v1 }, Landroid/view/View;->setX(F)V
    goto/16 :L0
  :L6
  .line 612
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mSignalCluster:Landroid/view/View;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mSystemIconsSuperContainer:Landroid/view/View;
    invoke-virtual { v1 }, Landroid/view/View;->getX()F
    move-result v1
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mSystemIconsSuperContainer:Landroid/view/View;
  .line 613
    invoke-virtual { v2 }, Landroid/view/View;->getWidth()I
    move-result v2
    int-to-float v2, v2
    add-float/2addr v1, v2
  .line 612
    invoke-virtual { v0, v1 }, Landroid/view/View;->setX(F)V
    goto/16 :L1
  :L7
  .line 618
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mSignalCluster:Landroid/view/View;
    if-eqz v0, :L2
  .line 619
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mSignalCluster:Landroid/view/View;
    invoke-virtual { v0, v3 }, Landroid/view/View;->setTranslationX(F)V
  .line 620
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mSignalCluster:Landroid/view/View;
    invoke-virtual { v0, v3 }, Landroid/view/View;->setTranslationY(F)V
    goto/16 :L2
.end method

.method private captureLayoutValues(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;)V
  .registers 6
  .prologue
    const/high16 v1, 0x3f800000
    const/4 v2, 0
  .line 548
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mExpanded:Z
    if-eqz v0, :L5
    move v0, v1
  :L0
    iput v0, p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;->timeScale:F
  .line 549
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mClock:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->getBottom()I
    move-result v0
    int-to-float v0, v0
    iput v0, p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;->clockY:F
  .line 550
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mDateGroup:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->getTop()I
    move-result v0
    int-to-float v0, v0
    iput v0, p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;->dateY:F
  .line 551
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mEmergencyCallsOnly:Landroid/widget/TextView;
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->getAlphaForVisibility(Landroid/view/View;)F
    move-result v0
    iput v0, p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;->emergencyCallsOnlyAlpha:F
  .line 552
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mAlarmStatus:Landroid/widget/TextView;
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->getAlphaForVisibility(Landroid/view/View;)F
    move-result v0
    iput v0, p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;->alarmStatusAlpha:F
  .line 553
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mDateCollapsed:Landroid/widget/TextView;
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->getAlphaForVisibility(Landroid/view/View;)F
    move-result v0
    iput v0, p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;->dateCollapsedAlpha:F
  .line 554
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mDateExpanded:Landroid/widget/TextView;
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->getAlphaForVisibility(Landroid/view/View;)F
    move-result v0
    iput v0, p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;->dateExpandedAlpha:F
  .line 555
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mMultiUserAvatar:Landroid/widget/ImageView;
    invoke-virtual { v0 }, Landroid/widget/ImageView;->getScaleX()F
    move-result v0
    iput v0, p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;->avatarScale:F
  .line 556
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mMultiUserSwitch:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/MultiUserSwitch;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/MultiUserSwitch;->getLeft()I
    move-result v0
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mMultiUserAvatar:Landroid/widget/ImageView;
    invoke-virtual { v3 }, Landroid/widget/ImageView;->getLeft()I
    move-result v3
    add-int/2addr v0, v3
    int-to-float v0, v0
    iput v0, p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;->avatarX:F
  .line 557
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mMultiUserSwitch:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/MultiUserSwitch;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/MultiUserSwitch;->getTop()I
    move-result v0
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mMultiUserAvatar:Landroid/widget/ImageView;
    invoke-virtual { v3 }, Landroid/widget/ImageView;->getTop()I
    move-result v3
    add-int/2addr v0, v3
    int-to-float v0, v0
    iput v0, p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;->avatarY:F
  .line 558
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->getLayoutDirection()I
    move-result v0
    if-nez v0, :L6
  .line 559
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mSystemIconsSuperContainer:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->getLeft()I
    move-result v0
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mSystemIconsContainer:Landroid/view/ViewGroup;
  .line 560
    invoke-virtual { v3 }, Landroid/view/ViewGroup;->getRight()I
    move-result v3
    add-int/2addr v0, v3
    int-to-float v0, v0
    iput v0, p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;->batteryX:F
  :L1
  .line 565
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mSystemIconsSuperContainer:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->getTop()I
    move-result v0
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mSystemIconsContainer:Landroid/view/ViewGroup;
    invoke-virtual { v3 }, Landroid/view/ViewGroup;->getTop()I
    move-result v3
    add-int/2addr v0, v3
    int-to-float v0, v0
    iput v0, p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;->batteryY:F
  .line 566
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mBatteryLevel:Landroid/widget/TextView;
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->getAlphaForVisibility(Landroid/view/View;)F
    move-result v0
    iput v0, p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;->batteryLevelAlpha:F
  .line 567
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mSettingsButton:Landroid/view/View;
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->getAlphaForVisibility(Landroid/view/View;)F
    move-result v0
    iput v0, p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;->settingsAlpha:F
  .line 568
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mExpanded:Z
    if-eqz v0, :L7
    move v0, v2
  :L2
  .line 570
    iput v0, p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;->settingsTranslation:F
  .line 571
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mSignalClusterDetached:Z
    if-eqz v0, :L3
    move v1, v2
  :L3
    iput v1, p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;->signalClusterAlpha:F
  .line 572
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mExpanded:Z
    if-nez v0, :L4
    const/high16 v2, 0x42b40000
  :L4
    iput v2, p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;->settingsRotation:F
  .line 573
    return-void
  :L5
  .line 548
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mClockCollapsedScaleFactor:F
    goto/16 :L0
  :L6
  .line 562
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mSystemIconsSuperContainer:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->getLeft()I
    move-result v0
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mSystemIconsContainer:Landroid/view/ViewGroup;
  .line 563
    invoke-virtual { v3 }, Landroid/view/ViewGroup;->getLeft()I
    move-result v3
    add-int/2addr v0, v3
    int-to-float v0, v0
    iput v0, p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;->batteryX:F
    goto :L1
  :L7
  .line 570
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mMultiUserSwitch:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/MultiUserSwitch;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/MultiUserSwitch;->getLeft()I
    move-result v0
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mSettingsButton:Landroid/view/View;
    invoke-virtual { v3 }, Landroid/view/View;->getLeft()I
    move-result v3
    sub-int/2addr v0, v3
    int-to-float v0, v0
    goto :L2
.end method

.method private getAlphaForVisibility(Landroid/view/View;)F
  .registers 3
  .prologue
  .line 576
    if-eqz p1, :L0
    invoke-virtual { p1 }, Landroid/view/View;->getVisibility()I
    move-result v0
    if-nez v0, :L2
  :L0
    const/high16 v0, 0x3f800000
  :L1
    return v0
  :L2
    const/4 v0, 0
    goto :L1
.end method

.method private loadDimens()V
  .registers 3
  .prologue
  .line 239
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$dimen;->status_bar_header_height:I
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mCollapsedHeight:I
  .line 240
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$dimen;->status_bar_header_height_expanded:I
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mExpandedHeight:I
  .line 243
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$dimen;->multi_user_switch_expanded_margin:I
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mMultiUserExpandedMargin:I
  .line 245
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$dimen;->multi_user_switch_collapsed_margin:I
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mMultiUserCollapsedMargin:I
  .line 247
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$dimen;->clock_expanded_bottom_margin:I
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mClockMarginBottomExpanded:I
  .line 248
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->updateClockCollapsedMargin()V
  .line 250
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$dimen;->multi_user_switch_width_collapsed:I
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mMultiUserSwitchWidthCollapsed:I
  .line 252
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$dimen;->multi_user_switch_width_expanded:I
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mMultiUserSwitchWidthExpanded:I
  .line 254
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$dimen;->multi_user_avatar_collapsed_size:I
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v0
    int-to-float v0, v0
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mMultiUserAvatar:Landroid/widget/ImageView;
  .line 255
    invoke-virtual { v1 }, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v1
    iget v1, v1, Landroid/view/ViewGroup$LayoutParams;->width:I
    int-to-float v1, v1
    div-float/2addr v0, v1
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mAvatarCollapsedScaleFactor:F
  .line 256
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$dimen;->qs_time_collapsed_size:I
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mClockCollapsedSize:I
  .line 257
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$dimen;->qs_time_expanded_size:I
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mClockExpandedSize:I
  .line 258
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mClockCollapsedSize:I
    int-to-float v0, v0
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mClockExpandedSize:I
    int-to-float v1, v1
    div-float/2addr v0, v1
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mClockCollapsedScaleFactor:F
  .line 260
    return-void
.end method

.method private reattachSignalCluster()V
  .registers 4
  .prologue
  .line 346
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->getOverlay()Landroid/view/ViewGroupOverlay;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mSignalCluster:Landroid/view/View;
    invoke-virtual { v0, v1 }, Landroid/view/ViewGroupOverlay;->remove(Landroid/view/View;)V
  .line 347
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mSystemIcons:Landroid/widget/LinearLayout;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mSignalCluster:Landroid/view/View;
    const/4 v2, 1
    invoke-virtual { v0, v1, v2 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;I)V
  .line 348
    return-void
.end method

.method private requestCaptureValues()V
  .registers 2
  .prologue
  .line 234
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mCaptureValues:Z
  .line 235
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->requestLayout()V
  .line 236
    return-void
.end method

.method private setClipping(F)V
  .registers 7
  .prologue
  .line 479
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mClipBounds:Landroid/graphics/Rect;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->getPaddingLeft()I
    move-result v1
    const/4 v2, 0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->getWidth()I
    move-result v3
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->getPaddingRight()I
    move-result v4
    sub-int/2addr v3, v4
    float-to-int v4, p1
    invoke-virtual { v0, v1, v2, v3, v4 }, Landroid/graphics/Rect;->set(IIII)V
  .line 480
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mClipBounds:Landroid/graphics/Rect;
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->setClipBounds(Landroid/graphics/Rect;)V
  .line 481
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->invalidateOutline()V
  .line 482
    return-void
.end method

.method private startBatteryActivity()V
  .registers 4
  .prologue
  .line 513
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mActivityStarter:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/ActivityStarter;
    new-instance v1, Landroid/content/Intent;
    const-string v2, "android.intent.action.POWER_USAGE_SUMMARY"
    invoke-direct { v1, v2 }, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
    const/4 v2, 1
    invoke-interface { v0, v1, v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/ActivityStarter;->startActivity(Landroid/content/Intent;Z)V
  .line 515
    return-void
.end method

.method private startSettingsActivity()V
  .registers 4
  .prologue
  .line 508
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mActivityStarter:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/ActivityStarter;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-static { v1 }, Lcom/techno/technoui/themes/common/util/SettingsButtonApp;->intent(Landroid/content/Context;)Landroid/content/Intent;
    move-result-object v1
    const/4 v2, 1
    invoke-interface { v0, v1, v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/ActivityStarter;->startActivity(Landroid/content/Intent;Z)V
  .line 510
    return-void
.end method

.method private updateAmPmTranslation()V
  .registers 5
  .prologue
    const/4 v1, 1
  .line 391
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->getLayoutDirection()I
    move-result v0
    if-ne v0, v1, :L2
    move v0, v1
  :L0
  .line 392
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mAmPm:Landroid/widget/TextView;
    if-eqz v0, :L3
  :L1
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mTime:Landroid/widget/TextView;
    invoke-virtual { v0 }, Landroid/widget/TextView;->getWidth()I
    move-result v0
    mul-int/2addr v0, v1
    int-to-float v0, v0
    const/high16 v1, 0x3f800000
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mTime:Landroid/widget/TextView;
    invoke-virtual { v3 }, Landroid/widget/TextView;->getScaleX()F
    move-result v3
    sub-float/2addr v1, v3
    mul-float/2addr v0, v1
    invoke-virtual { v2, v0 }, Landroid/widget/TextView;->setTranslationX(F)V
  .line 393
    return-void
  :L2
  .line 391
    const/4 v0, 0
    goto :L0
  :L3
  .line 392
    const/4 v1, -1
    goto :L1
.end method

.method private updateAvatarScale()V
  .registers 3
  .prologue
    const/high16 v1, 0x3f800000
  .line 372
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mExpanded:Z
    if-eqz v0, :L1
  .line 373
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mMultiUserAvatar:Landroid/widget/ImageView;
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setScaleX(F)V
  .line 374
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mMultiUserAvatar:Landroid/widget/ImageView;
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setScaleY(F)V
  :L0
  .line 379
    return-void
  :L1
  .line 376
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mMultiUserAvatar:Landroid/widget/ImageView;
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mAvatarCollapsedScaleFactor:F
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setScaleX(F)V
  .line 377
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mMultiUserAvatar:Landroid/widget/ImageView;
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mAvatarCollapsedScaleFactor:F
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setScaleY(F)V
    goto :L0
.end method

.method private updateClickTargets()V
  .registers 3
  .prologue
  .line 418
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mMultiUserSwitch:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/MultiUserSwitch;
    iget-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mExpanded:Z
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/MultiUserSwitch;->setClickable(Z)V
  .line 419
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mMultiUserSwitch:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/MultiUserSwitch;
    iget-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mExpanded:Z
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/MultiUserSwitch;->setFocusable(Z)V
  .line 420
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mSystemIconsSuperContainer:Landroid/view/View;
    iget-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mExpanded:Z
    invoke-virtual { v0, v1 }, Landroid/view/View;->setClickable(Z)V
  .line 421
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mSystemIconsSuperContainer:Landroid/view/View;
    iget-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mExpanded:Z
    invoke-virtual { v0, v1 }, Landroid/view/View;->setFocusable(Z)V
  .line 422
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mAlarmStatus:Landroid/widget/TextView;
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mNextAlarm:Landroid/app/AlarmManager$AlarmClockInfo;
    if-eqz v0, :L1
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mNextAlarm:Landroid/app/AlarmManager$AlarmClockInfo;
    invoke-virtual { v0 }, Landroid/app/AlarmManager$AlarmClockInfo;->getShowIntent()Landroid/app/PendingIntent;
    move-result-object v0
    if-eqz v0, :L1
    const/4 v0, 1
  :L0
    invoke-virtual { v1, v0 }, Landroid/widget/TextView;->setClickable(Z)V
  .line 423
    return-void
  :L1
  .line 422
    const/4 v0, 0
    goto :L0
.end method

.method private updateClockCollapsedMargin()V
  .registers 6
  .prologue
    const/high16 v4, 0x3f800000
  .line 223
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->getResources()Landroid/content/res/Resources;
    move-result-object v0
  .line 224
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$dimen;->clock_collapsed_bottom_margin:I
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v1
  .line 225
    sget v2, Lcom/techno/technoui/themes/lollipop/panel/R$dimen;->clock_collapsed_bottom_margin_large_text:I
    invoke-virtual { v0, v2 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v0
  .line 227
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->getResources()Landroid/content/res/Resources;
    move-result-object v2
    invoke-virtual { v2 }, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;
    move-result-object v2
    iget v2, v2, Landroid/content/res/Configuration;->fontScale:F
    const v3, 1067869798
    invoke-static { v2, v4, v3 }, Lcom/techno/technoui/themes/lollipop/panel/MathUtils;->constrain(FFF)F
    move-result v2
    sub-float/2addr v2, v4
    const v3, 1050253720
    div-float/2addr v2, v3
  .line 229
    sub-float v3, v4, v2
    int-to-float v1, v1
    mul-float/2addr v1, v3
    int-to-float v0, v0
    mul-float/2addr v0, v2
    add-float/2addr v0, v1
    invoke-static { v0 }, Ljava/lang/Math;->round(F)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mClockMarginBottomCollapsed:I
  .line 230
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->requestLayout()V
  .line 231
    return-void
.end method

.method private updateClockLp()V
  .registers 4
  .prologue
  .line 426
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mExpanded:Z
    if-eqz v0, :L2
  .line 427
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mClockMarginBottomExpanded:I
    move v1, v0
  :L0
  .line 429
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mDateGroup:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;
  .line 430
    iget v2, v0, Landroid/widget/RelativeLayout$LayoutParams;->bottomMargin:I
    if-eq v1, v2, :L1
  .line 431
    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->bottomMargin:I
  .line 432
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mDateGroup:Landroid/view/View;
    invoke-virtual { v1, v0 }, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  :L1
  .line 434
    return-void
  :L2
  .line 428
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mClockMarginBottomCollapsed:I
    move v1, v0
    goto :L0
.end method

.method private updateClockScale()V
  .registers 5
  .prologue
    const/high16 v3, 0x3f800000
  .line 382
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mTime:Landroid/widget/TextView;
    const/4 v2, 0
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mExpanded:Z
    if-eqz v0, :L1
  .line 383
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mClockExpandedSize:I
    int-to-float v0, v0
  :L0
  .line 382
    invoke-virtual { v1, v2, v0 }, Landroid/widget/TextView;->setTextSize(IF)V
  .line 385
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mTime:Landroid/widget/TextView;
    invoke-virtual { v0, v3 }, Landroid/widget/TextView;->setScaleX(F)V
  .line 386
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mTime:Landroid/widget/TextView;
    invoke-virtual { v0, v3 }, Landroid/widget/TextView;->setScaleY(F)V
  .line 387
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->updateAmPmTranslation()V
  .line 388
    return-void
  :L1
  .line 384
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mClockCollapsedSize:I
    int-to-float v0, v0
    goto :L0
.end method

.method private updateHeights()V
  .registers 4
  .prologue
  .line 312
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mExpanded:Z
    if-eqz v0, :L2
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mExpandedHeight:I
  :L0
  .line 313
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v1
  .line 314
    iget v2, v1, Landroid/view/ViewGroup$LayoutParams;->height:I
    if-eq v2, v0, :L1
  .line 315
    iput v0, v1, Landroid/view/ViewGroup$LayoutParams;->height:I
  .line 316
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  :L1
  .line 318
    return-void
  :L2
  .line 312
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mCollapsedHeight:I
    goto :L0
.end method

.method private updateLayoutValues(F)V
  .registers 5
  .prologue
  .line 471
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mCaptureValues:Z
    if-eqz v0, :L1
  :L0
  .line 476
    return-void
  :L1
  .line 474
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mCurrentValues:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mCollapsedValues:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mExpandedValues:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;
    invoke-virtual { v0, v1, v2, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;->interpoloate(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;F)V
  .line 475
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mCurrentValues:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->applyLayoutValues(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;)V
    goto :L0
.end method

.method private updateListeners()V
  .registers 2
  .prologue
  .line 362
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mListening:Z
    if-eqz v0, :L1
  .line 363
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mBatteryController:Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/BatteryController;
    invoke-virtual { v0, p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/BatteryController;->addStateChangedCallback(Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/BatteryController$BatteryStateChangeCallback;)V
  .line 364
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mNextAlarmController:Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/NextAlarmController;
    invoke-virtual { v0, p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/NextAlarmController;->addStateChangedCallback(Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/NextAlarmController$NextAlarmChangeCallback;)V
  :L0
  .line 369
    return-void
  :L1
  .line 366
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mBatteryController:Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/BatteryController;
    invoke-virtual { v0, p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/BatteryController;->removeStateChangedCallback(Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/BatteryController$BatteryStateChangeCallback;)V
  .line 367
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mNextAlarmController:Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/NextAlarmController;
    invoke-virtual { v0, p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/NextAlarmController;->removeStateChangedCallback(Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/NextAlarmController$NextAlarmChangeCallback;)V
    goto :L0
.end method

.method private updateMultiUserSwitch()V
  .registers 5
  .prologue
  .line 439
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mExpanded:Z
    if-eqz v0, :L3
  .line 440
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mMultiUserExpandedMargin:I
  .line 441
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mMultiUserSwitchWidthExpanded:I
    move v1, v0
  :L0
  .line 446
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mMultiUserSwitch:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/MultiUserSwitch;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/MultiUserSwitch;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
    check-cast v0, Landroid/view/ViewGroup$MarginLayoutParams;
  .line 447
    invoke-virtual { v0 }, Landroid/view/ViewGroup$MarginLayoutParams;->getMarginEnd()I
    move-result v3
    if-ne v2, v3, :L1
    iget v3, v0, Landroid/view/ViewGroup$MarginLayoutParams;->width:I
    if-eq v3, v1, :L2
  :L1
  .line 448
    invoke-virtual { v0, v2 }, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V
  .line 449
    iput v1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->width:I
  .line 450
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mMultiUserSwitch:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/MultiUserSwitch;
    invoke-virtual { v1, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/MultiUserSwitch;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  :L2
  .line 452
    return-void
  :L3
  .line 443
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mMultiUserCollapsedMargin:I
  .line 444
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mMultiUserSwitchWidthCollapsed:I
    move v1, v0
    goto :L0
.end method

.method private updateSignalClusterDetachment()V
  .registers 4
  .prologue
  .line 334
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mExpanded:Z
  .line 335
    iget-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mSignalClusterDetached:Z
    if-eq v0, v1, :L0
  .line 336
    if-eqz v0, :L1
  .line 337
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->getOverlay()Landroid/view/ViewGroupOverlay;
    move-result-object v1
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mSignalCluster:Landroid/view/View;
    invoke-virtual { v1, v2 }, Landroid/view/ViewGroupOverlay;->add(Landroid/view/View;)V
  :L0
  .line 342
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mSignalClusterDetached:Z
  .line 343
    return-void
  :L1
  .line 339
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->reattachSignalCluster()V
    goto :L0
.end method

.method private updateSystemIconsLayoutParams()V
  .registers 5
  .prologue
    const/16 v3, 16
  .line 351
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mSystemIconsSuperContainer:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;
  .line 352
    iget-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mExpanded:Z
    if-eqz v1, :L2
  .line 353
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mSettingsButton:Landroid/view/View;
    invoke-virtual { v1 }, Landroid/view/View;->getId()I
    move-result v1
  :L0
  .line 355
    invoke-virtual { v0 }, Landroid/widget/RelativeLayout$LayoutParams;->getRules()[I
    move-result-object v2
    aget v2, v2, v3
    if-eq v1, v2, :L1
  .line 356
    invoke-virtual { v0, v3, v1 }, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V
  .line 357
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mSystemIconsSuperContainer:Landroid/view/View;
    invoke-virtual { v1, v0 }, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  :L1
  .line 359
    return-void
  :L2
  .line 354
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mMultiUserSwitch:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/MultiUserSwitch;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/MultiUserSwitch;->getId()I
    move-result v1
    goto :L0
.end method

.method private updateVisibilities()V
  .registers 6
  .prologue
    const/16 v3, 8
    const/4 v2, 4
    const/4 v1, 0
  .line 321
    iget-object v4, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mDateCollapsed:Landroid/widget/TextView;
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mExpanded:Z
    if-eqz v0, :L8
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mAlarmShowing:Z
    if-eqz v0, :L8
    move v0, v1
  :L0
    invoke-virtual { v4, v0 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 322
    iget-object v4, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mDateExpanded:Landroid/widget/TextView;
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mExpanded:Z
    if-eqz v0, :L9
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mAlarmShowing:Z
    if-eqz v0, :L9
    move v0, v2
  :L1
    invoke-virtual { v4, v0 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 323
    iget-object v4, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mAlarmStatus:Landroid/widget/TextView;
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mExpanded:Z
    if-eqz v0, :L10
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mAlarmShowing:Z
    if-eqz v0, :L10
    move v0, v1
  :L2
    invoke-virtual { v4, v0 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 324
    iget-object v4, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mSettingsButton:Landroid/view/View;
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mExpanded:Z
    if-eqz v0, :L11
    move v0, v1
  :L3
    invoke-virtual { v4, v0 }, Landroid/view/View;->setVisibility(I)V
  .line 325
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mQsDetailHeader:Landroid/view/View;
    iget-boolean v4, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mExpanded:Z
    if-eqz v4, :L4
    iget-boolean v4, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mShowingDetail:Z
    if-eqz v4, :L4
    move v2, v1
  :L4
    invoke-virtual { v0, v2 }, Landroid/view/View;->setVisibility(I)V
  .line 326
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mSignalCluster:Landroid/view/View;
    if-eqz v0, :L5
  .line 327
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->updateSignalClusterDetachment()V
  :L5
  .line 329
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mEmergencyCallsOnly:Landroid/widget/TextView;
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mExpanded:Z
    if-eqz v0, :L12
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mShowEmergencyCallsOnly:Z
    if-eqz v0, :L12
    move v0, v1
  :L6
    invoke-virtual { v2, v0 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 330
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mBatteryLevel:Landroid/widget/TextView;
    iget-boolean v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mExpanded:Z
    if-eqz v2, :L13
  :L7
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 331
    return-void
  :L8
    move v0, v2
  .line 321
    goto :L0
  :L9
    move v0, v1
  .line 322
    goto :L1
  :L10
    move v0, v2
  .line 323
    goto :L2
  :L11
    move v0, v2
  .line 324
    goto :L3
  :L12
    move v0, v3
  .line 329
    goto :L6
  :L13
    move v1, v3
  .line 330
    goto :L7
.end method

.method protected dispatchSetPressed(Z)V
  .registers 2
  .prologue
  .line 545
    return-void
.end method

.method public getCollapsedHeight()I
  .registers 2
  .prologue
  .line 276
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mCollapsedHeight:I
    return v0
.end method

.method public getExpandedHeight()I
  .registers 2
  .prologue
  .line 280
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mExpandedHeight:I
    return v0
.end method

.method public onBatteryLevelChanged(IZZ)V
  .registers 10
  .prologue
  .line 397
    invoke-static { }, Ljava/text/NumberFormat;->getPercentInstance()Ljava/text/NumberFormat;
    move-result-object v0
    int-to-double v2, p1
    const-wide v4, 4636737291354636288L
    div-double/2addr v2, v4
    invoke-virtual { v0, v2, v3 }, Ljava/text/NumberFormat;->format(D)Ljava/lang/String;
    move-result-object v0
  .line 398
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mBatteryLevel:Landroid/widget/TextView;
    invoke-virtual { v1, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 399
    return-void
.end method

.method public onClick(Landroid/view/View;)V
  .catch Landroid/app/PendingIntent$CanceledException; { :L3 .. :L4 } :L5
  .registers 3
  .prologue
  .line 495
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mSettingsButton:Landroid/view/View;
    if-ne p1, v0, :L1
  .line 496
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->startSettingsActivity()V
  :L0
  .line 505
    return-void
  :L1
  .line 497
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mSystemIconsSuperContainer:Landroid/view/View;
    if-ne p1, v0, :L2
  .line 498
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->startBatteryActivity()V
    goto :L0
  :L2
  .line 499
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mAlarmStatus:Landroid/widget/TextView;
    if-ne p1, v0, :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mNextAlarm:Landroid/app/AlarmManager$AlarmClockInfo;
    if-eqz v0, :L0
  .line 500
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mNextAlarm:Landroid/app/AlarmManager$AlarmClockInfo;
    invoke-virtual { v0 }, Landroid/app/AlarmManager$AlarmClockInfo;->getShowIntent()Landroid/app/PendingIntent;
    move-result-object v0
  .line 501
    if-eqz v0, :L0
  :L3
  .line 502
    invoke-virtual { v0 }, Landroid/app/PendingIntent;->send()V
  :L4
    goto :L0
  :L5
    move-exception v0
    goto :L0
.end method

.method protected onConfigurationChanged(Landroid/content/res/Configuration;)V
  .registers 4
  .prologue
  .line 200
    invoke-super { p0, p1 }, Landroid/widget/RelativeLayout;->onConfigurationChanged(Landroid/content/res/Configuration;)V
  .line 201
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mBatteryLevel:Landroid/widget/TextView;
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$dimen;->battery_level_text_size:I
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/FontSizeUtils;->updateFontSize(Landroid/widget/TextView;I)V
  .line 202
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mEmergencyCallsOnly:Landroid/widget/TextView;
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$dimen;->qs_emergency_calls_only_text_size:I
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/FontSizeUtils;->updateFontSize(Landroid/widget/TextView;I)V
  .line 204
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mDateCollapsed:Landroid/widget/TextView;
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$dimen;->qs_date_collapsed_size:I
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/FontSizeUtils;->updateFontSize(Landroid/widget/TextView;I)V
  .line 205
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mDateExpanded:Landroid/widget/TextView;
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$dimen;->qs_date_collapsed_size:I
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/FontSizeUtils;->updateFontSize(Landroid/widget/TextView;I)V
  .line 206
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mAlarmStatus:Landroid/widget/TextView;
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$dimen;->qs_date_collapsed_size:I
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/FontSizeUtils;->updateFontSize(Landroid/widget/TextView;I)V
  .line 207
    const v0, 16908310
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$dimen;->qs_detail_header_text_size:I
    invoke-static { p0, v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/FontSizeUtils;->updateFontSize(Landroid/view/View;II)V
  .line 208
    const v0, 16908311
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$dimen;->qs_detail_header_text_size:I
    invoke-static { p0, v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/FontSizeUtils;->updateFontSize(Landroid/view/View;II)V
  .line 209
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mAmPm:Landroid/widget/TextView;
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$dimen;->qs_time_collapsed_size:I
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/FontSizeUtils;->updateFontSize(Landroid/widget/TextView;I)V
  .line 210
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$id;->empty_time_view:I
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$dimen;->qs_time_expanded_size:I
    invoke-static { p0, v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/FontSizeUtils;->updateFontSize(Landroid/view/View;II)V
  .line 212
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mEmergencyCallsOnly:Landroid/widget/TextView;
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$string;->emergency_calls_only:I
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(I)V
  .line 214
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$dimen;->qs_time_collapsed_size:I
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mClockCollapsedSize:I
  .line 215
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$dimen;->qs_time_expanded_size:I
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mClockExpandedSize:I
  .line 216
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mClockCollapsedSize:I
    int-to-float v0, v0
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mClockExpandedSize:I
    int-to-float v1, v1
    div-float/2addr v0, v1
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mClockCollapsedScaleFactor:F
  .line 218
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->updateClockScale()V
  .line 219
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->updateClockCollapsedMargin()V
  .line 220
    return-void
.end method

.method protected onFinishInflate()V
  .registers 3
  .prologue
  .line 131
    invoke-super { p0 }, Landroid/widget/RelativeLayout;->onFinishInflate()V
  .line 132
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$id;->system_icons_super_container:I
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->findViewById(I)Landroid/view/View;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mSystemIconsSuperContainer:Landroid/view/View;
  .line 133
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$id;->system_icons_container:I
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/view/ViewGroup;
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mSystemIconsContainer:Landroid/view/ViewGroup;
  .line 134
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mSystemIconsSuperContainer:Landroid/view/View;
    invoke-virtual { v0, p0 }, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 135
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$id;->date_group:I
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->findViewById(I)Landroid/view/View;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mDateGroup:Landroid/view/View;
  .line 136
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$id;->clock:I
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->findViewById(I)Landroid/view/View;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mClock:Landroid/view/View;
  .line 137
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$id;->time_view:I
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mTime:Landroid/widget/TextView;
  .line 138
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$id;->am_pm_view:I
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mAmPm:Landroid/widget/TextView;
  .line 139
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$id;->multi_user_switch:I
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/MultiUserSwitch;
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mMultiUserSwitch:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/MultiUserSwitch;
  .line 140
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$id;->multi_user_avatar:I
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/ImageView;
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mMultiUserAvatar:Landroid/widget/ImageView;
  .line 141
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$id;->date_collapsed:I
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mDateCollapsed:Landroid/widget/TextView;
  .line 142
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$id;->date_expanded:I
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mDateExpanded:Landroid/widget/TextView;
  .line 143
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$id;->settings_button:I
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->findViewById(I)Landroid/view/View;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mSettingsButton:Landroid/view/View;
  .line 144
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mSettingsButton:Landroid/view/View;
    invoke-virtual { v0, p0 }, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 145
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$id;->qs_detail_header:I
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->findViewById(I)Landroid/view/View;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mQsDetailHeader:Landroid/view/View;
  .line 146
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mQsDetailHeader:Landroid/view/View;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/view/View;->setAlpha(F)V
  .line 147
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mQsDetailHeader:Landroid/view/View;
    const v1, 16908310
    invoke-virtual { v0, v1 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mQsDetailHeaderTitle:Landroid/widget/TextView;
  .line 148
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mQsDetailHeader:Landroid/view/View;
    const v1, 16908311
    invoke-virtual { v0, v1 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/Switch;
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mQsDetailHeaderSwitch:Landroid/widget/Switch;
  .line 149
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$id;->qs_detail_header_progress:I
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/ImageView;
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mQsDetailHeaderProgress:Landroid/widget/ImageView;
  .line 150
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$id;->header_emergency_calls_only:I
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mEmergencyCallsOnly:Landroid/widget/TextView;
  .line 151
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$id;->battery_level:I
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mBatteryLevel:Landroid/widget/TextView;
  .line 152
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$id;->alarm_status:I
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mAlarmStatus:Landroid/widget/TextView;
  .line 153
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mAlarmStatus:Landroid/widget/TextView;
    invoke-virtual { v0, p0 }, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 154
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$id;->signal_cluster:I
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->findViewById(I)Landroid/view/View;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mSignalCluster:Landroid/view/View;
  .line 155
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$id;->system_icons:I
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/LinearLayout;
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mSystemIcons:Landroid/widget/LinearLayout;
  .line 156
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->loadDimens()V
  .line 157
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->updateVisibilities()V
  .line 158
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->updateClockScale()V
  .line 159
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->updateAvatarScale()V
  .line 160
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$1;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$1;-><init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;)V
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V
  .line 174
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$2;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$2;-><init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;)V
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V
  .line 180
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->requestCaptureValues()V
  .line 181
    return-void
.end method

.method protected onLayout(ZIIII)V
  .registers 9
  .prologue
  .line 185
    invoke-super/range { p0 .. p5 }, Landroid/widget/RelativeLayout;->onLayout(ZIIII)V
  .line 186
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mCaptureValues:Z
    if-eqz v0, :L1
  .line 187
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mExpanded:Z
    if-eqz v0, :L2
  .line 188
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mExpandedValues:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->captureLayoutValues(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;)V
  :L0
  .line 192
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mCaptureValues:Z
  .line 193
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mCurrentT:F
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->updateLayoutValues(F)V
  :L1
  .line 195
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mAlarmStatus:Landroid/widget/TextView;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mDateGroup:Landroid/view/View;
    invoke-virtual { v1 }, Landroid/view/View;->getLeft()I
    move-result v1
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mDateCollapsed:Landroid/widget/TextView;
    invoke-virtual { v2 }, Landroid/widget/TextView;->getRight()I
    move-result v2
    add-int/2addr v1, v2
    int-to-float v1, v1
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setX(F)V
  .line 196
    return-void
  :L2
  .line 190
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mCollapsedValues:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->captureLayoutValues(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;)V
    goto :L0
.end method

.method public onNextAlarmChanged(Landroid/app/AlarmManager$AlarmClockInfo;)V
  .registers 4
  .prologue
  .line 408
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mNextAlarm:Landroid/app/AlarmManager$AlarmClockInfo;
  .line 409
    if-eqz p1, :L0
  .line 410
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mAlarmStatus:Landroid/widget/TextView;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-static { v1, p1 }, Lcom/techno/technoui/themes/lollipop/panel/keyguard/KeyguardStatusView;->formatNextAlarm(Landroid/content/Context;Landroid/app/AlarmManager$AlarmClockInfo;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  :L0
  .line 412
    if-eqz p1, :L2
    const/4 v0, 1
  :L1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mAlarmShowing:Z
  .line 413
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->updateEverything()V
  .line 414
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->requestCaptureValues()V
  .line 415
    return-void
  :L2
  .line 412
    const/4 v0, 0
    goto :L1
.end method

.method public onPowerSaveChanged()V
  .registers 1
  .prologue
  .line 404
    return-void
.end method

.method public setActivityStarter(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/ActivityStarter;)V
  .registers 2
  .prologue
  .line 263
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mActivityStarter:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/ActivityStarter;
  .line 264
    return-void
.end method

.method public setBatteryController(Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/BatteryController;)V
  .registers 3
  .prologue
  .line 267
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mBatteryController:Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/BatteryController;
  .line 268
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$id;->battery:I
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/lollipop/panel/BatteryMeterView;
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/BatteryMeterView;->setBatteryController(Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/BatteryController;)V
  .line 269
    return-void
.end method

.method public setExpanded(Z)V
  .registers 3
  .prologue
  .line 292
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mExpanded:Z
    if-eq p1, v0, :L2
    const/4 v0, 1
  :L0
  .line 293
    iput-boolean p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mExpanded:Z
  .line 294
    if-eqz v0, :L1
  .line 295
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->updateEverything()V
  :L1
  .line 297
    return-void
  :L2
  .line 292
    const/4 v0, 0
    goto :L0
.end method

.method public setExpansion(F)V
  .registers 5
  .prologue
  .line 455
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mExpanded:Z
    if-nez v0, :L0
  .line 456
    const/4 p1, 0
  :L0
  .line 458
    iput p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mCurrentT:F
  .line 459
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mCollapsedHeight:I
    int-to-float v0, v0
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mExpandedHeight:I
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mCollapsedHeight:I
    sub-int/2addr v1, v2
    int-to-float v1, v1
    mul-float/2addr v1, p1
    add-float/2addr v0, v1
  .line 460
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mCollapsedHeight:I
    int-to-float v1, v1
    cmpg-float v1, v0, v1
    if-gez v1, :L1
  .line 461
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mCollapsedHeight:I
    int-to-float v0, v0
  :L1
  .line 463
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mExpandedHeight:I
    int-to-float v1, v1
    cmpl-float v1, v0, v1
    if-lez v1, :L2
  .line 464
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mExpandedHeight:I
    int-to-float v0, v0
  :L2
  .line 466
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->setClipping(F)V
  .line 467
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->updateLayoutValues(F)V
  .line 468
    return-void
.end method

.method public setListening(Z)V
  .registers 3
  .prologue
  .line 284
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mListening:Z
    if-ne p1, v0, :L1
  :L0
  .line 289
    return-void
  :L1
  .line 287
    iput-boolean p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mListening:Z
  .line 288
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->updateListeners()V
    goto :L0
.end method

.method public setNextAlarmController(Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/NextAlarmController;)V
  .registers 2
  .prologue
  .line 272
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mNextAlarmController:Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/NextAlarmController;
  .line 273
    return-void
.end method

.method public setQSPanel(Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;)V
  .registers 4
  .prologue
  .line 518
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mQSPanel:Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;
  .line 519
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mQSPanel:Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;
    if-eqz v0, :L0
  .line 520
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mQSPanel:Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mQsPanelCallback:Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$Callback;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->setCallback(Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$Callback;)V
  :L0
  .line 522
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mMultiUserSwitch:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/MultiUserSwitch;
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/MultiUserSwitch;->setQsPanel(Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;)V
  .line 523
    return-void
.end method

.method public setShowEmergencyCallsOnly(Z)V
  .registers 3
  .prologue
  .line 531
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mShowEmergencyCallsOnly:Z
    if-eq p1, v0, :L2
    const/4 v0, 1
  :L0
  .line 532
    if-eqz v0, :L1
  .line 533
    iput-boolean p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mShowEmergencyCallsOnly:Z
  .line 534
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->mExpanded:Z
    if-eqz v0, :L1
  .line 535
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->updateEverything()V
  .line 536
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->requestCaptureValues()V
  :L1
  .line 539
    return-void
  :L2
  .line 531
    const/4 v0, 0
    goto :L0
.end method

.method public setUserInfoController(Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/UserInfoController;)V
  .registers 3
  .prologue
  .line 485
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$3;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$3;-><init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;)V
    invoke-virtual { p1, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/UserInfoController;->addListener(Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/UserInfoController$OnUserInfoChangedListener;)V
  .line 491
    return-void
.end method

.method public shouldDelayChildPressedState()Z
  .registers 2
  .prologue
  .line 527
    const/4 v0, 1
    return v0
.end method

.method public updateEverything()V
  .registers 1
  .prologue
  .line 300
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->updateHeights()V
  .line 301
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->updateVisibilities()V
  .line 302
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->updateSystemIconsLayoutParams()V
  .line 303
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->updateClickTargets()V
  .line 304
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->updateMultiUserSwitch()V
  .line 305
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->updateClockScale()V
  .line 306
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->updateAvatarScale()V
  .line 307
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->updateClockLp()V
  .line 308
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->requestCaptureValues()V
  .line 309
    return-void
.end method
