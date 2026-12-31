.class public final Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;
.super Ljava/lang/Object;
.source "StatusBarHeaderView.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 26
  name = "LayoutValues"
.end annotation

.field alarmStatusAlpha:F

.field avatarScale:F

.field avatarX:F

.field avatarY:F

.field batteryLevelAlpha:F

.field batteryX:F

.field batteryY:F

.field clockY:F

.field dateCollapsedAlpha:F

.field dateExpandedAlpha:F

.field dateY:F

.field emergencyCallsOnlyAlpha:F

.field settingsAlpha:F

.field settingsRotation:F

.field settingsTranslation:F

.field signalClusterAlpha:F

.field timeScale:F

.method private constructor <init>()V
  .registers 2
  .prologue
  .line 646
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 652
    const/high16 v0, 0x3f800000
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;->timeScale:F
    return-void
.end method

.method synthetic constructor <init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$1;)V
  .registers 2
  .prologue
  .line 646
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;-><init>()V
    return-void
.end method

.method public interpoloate(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;F)V
  .registers 10
  .prologue
    const/high16 v5, 0x40000000
    const/4 v4, 0
    const/high16 v3, 0x3f800000
  .line 667
    iget v0, p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;->timeScale:F
    sub-float v1, v3, p3
    mul-float/2addr v0, v1
    iget v1, p2, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;->timeScale:F
    mul-float/2addr v1, p3
    add-float/2addr v0, v1
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;->timeScale:F
  .line 668
    iget v0, p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;->clockY:F
    sub-float v1, v3, p3
    mul-float/2addr v0, v1
    iget v1, p2, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;->clockY:F
    mul-float/2addr v1, p3
    add-float/2addr v0, v1
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;->clockY:F
  .line 669
    iget v0, p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;->dateY:F
    sub-float v1, v3, p3
    mul-float/2addr v0, v1
    iget v1, p2, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;->dateY:F
    mul-float/2addr v1, p3
    add-float/2addr v0, v1
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;->dateY:F
  .line 670
    iget v0, p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;->avatarScale:F
    sub-float v1, v3, p3
    mul-float/2addr v0, v1
    iget v1, p2, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;->avatarScale:F
    mul-float/2addr v1, p3
    add-float/2addr v0, v1
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;->avatarScale:F
  .line 671
    iget v0, p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;->avatarX:F
    sub-float v1, v3, p3
    mul-float/2addr v0, v1
    iget v1, p2, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;->avatarX:F
    mul-float/2addr v1, p3
    add-float/2addr v0, v1
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;->avatarX:F
  .line 672
    iget v0, p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;->avatarY:F
    sub-float v1, v3, p3
    mul-float/2addr v0, v1
    iget v1, p2, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;->avatarY:F
    mul-float/2addr v1, p3
    add-float/2addr v0, v1
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;->avatarY:F
  .line 673
    iget v0, p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;->batteryX:F
    sub-float v1, v3, p3
    mul-float/2addr v0, v1
    iget v1, p2, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;->batteryX:F
    mul-float/2addr v1, p3
    add-float/2addr v0, v1
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;->batteryX:F
  .line 674
    iget v0, p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;->batteryY:F
    sub-float v1, v3, p3
    mul-float/2addr v0, v1
    iget v1, p2, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;->batteryY:F
    mul-float/2addr v1, p3
    add-float/2addr v0, v1
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;->batteryY:F
  .line 675
    iget v0, p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;->settingsTranslation:F
    sub-float v1, v3, p3
    mul-float/2addr v0, v1
    iget v1, p2, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;->settingsTranslation:F
    mul-float/2addr v1, p3
    add-float/2addr v0, v1
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;->settingsTranslation:F
  .line 677
    const/high16 v0, 0x3f000000
    sub-float v0, p3, v0
    invoke-static { v4, v0 }, Ljava/lang/Math;->max(FF)F
    move-result v0
    mul-float/2addr v0, v5
  .line 678
    iget v1, p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;->settingsRotation:F
    sub-float v2, v3, v0
    mul-float/2addr v1, v2
    iget v2, p2, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;->settingsRotation:F
    mul-float/2addr v2, v0
    add-float/2addr v1, v2
    iput v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;->settingsRotation:F
  .line 679
    iget v1, p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;->emergencyCallsOnlyAlpha:F
    sub-float v2, v3, v0
    mul-float/2addr v1, v2
    iget v2, p2, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;->emergencyCallsOnlyAlpha:F
    mul-float/2addr v0, v2
    add-float/2addr v0, v1
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;->emergencyCallsOnlyAlpha:F
  .line 682
    mul-float v0, v5, p3
    invoke-static { v3, v0 }, Ljava/lang/Math;->min(FF)F
    move-result v0
  .line 683
    iget v1, p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;->signalClusterAlpha:F
    sub-float v2, v3, v0
    mul-float/2addr v1, v2
    iget v2, p2, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;->signalClusterAlpha:F
    mul-float/2addr v0, v2
    add-float/2addr v0, v1
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;->signalClusterAlpha:F
  .line 685
    const v0, 1060320051
    sub-float v0, p3, v0
    invoke-static { v4, v0 }, Ljava/lang/Math;->max(FF)F
    move-result v0
    const v1, 1050253722
    div-float/2addr v0, v1
  .line 686
    iget v1, p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;->batteryLevelAlpha:F
    sub-float v2, v3, v0
    mul-float/2addr v1, v2
    iget v2, p2, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;->batteryLevelAlpha:F
    mul-float/2addr v2, v0
    add-float/2addr v1, v2
    iput v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;->batteryLevelAlpha:F
  .line 687
    iget v1, p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;->settingsAlpha:F
    sub-float v2, v3, v0
    mul-float/2addr v1, v2
    iget v2, p2, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;->settingsAlpha:F
    mul-float/2addr v2, v0
    add-float/2addr v1, v2
    iput v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;->settingsAlpha:F
  .line 688
    iget v1, p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;->dateExpandedAlpha:F
    sub-float v2, v3, v0
    mul-float/2addr v1, v2
    iget v2, p2, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;->dateExpandedAlpha:F
    mul-float/2addr v2, v0
    add-float/2addr v1, v2
    iput v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;->dateExpandedAlpha:F
  .line 689
    iget v1, p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;->dateCollapsedAlpha:F
    sub-float v2, v3, v0
    mul-float/2addr v1, v2
    iget v2, p2, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;->dateCollapsedAlpha:F
    mul-float/2addr v2, v0
    add-float/2addr v1, v2
    iput v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;->dateCollapsedAlpha:F
  .line 690
    iget v1, p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;->alarmStatusAlpha:F
    sub-float v2, v3, v0
    mul-float/2addr v1, v2
    iget v2, p2, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;->alarmStatusAlpha:F
    mul-float/2addr v0, v2
    add-float/2addr v0, v1
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$LayoutValues;->alarmStatusAlpha:F
  .line 691
    return-void
.end method
