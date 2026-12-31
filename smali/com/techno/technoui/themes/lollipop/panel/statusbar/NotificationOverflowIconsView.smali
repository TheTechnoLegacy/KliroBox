.class public Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationOverflowIconsView;
.super Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/IconMerger;
.source "NotificationOverflowIconsView.java"

.field private mIconSize:I

.field private mMoreText:Landroid/widget/TextView;

.field private mNotificationColorUtil:Lcom/techno/technoui/themes/lollipop/panel/NotificationColorUtil;

.field private mTintColor:I

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 3
  .prologue
  .line 42
    invoke-direct { p0, p1, p2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/IconMerger;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 43
    return-void
.end method

.method private applyColor(Landroid/app/Notification;Lcom/techno/technoui/themes/lollipop/panel/statusbar/StatusBarIconView;)V
  .registers 5
  .prologue
  .line 69
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationOverflowIconsView;->mTintColor:I
    sget-object v1, Landroid/graphics/PorterDuff$Mode;->MULTIPLY:Landroid/graphics/PorterDuff$Mode;
    invoke-virtual { p2, v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/StatusBarIconView;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V
  .line 70
    return-void
.end method

.method private updateMoreText()V
  .registers 7
  .prologue
  .line 73
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationOverflowIconsView;->mMoreText:Landroid/widget/TextView;
  .line 74
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationOverflowIconsView;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    sget v2, Lcom/techno/technoui/themes/lollipop/panel/R$string;->keyguard_more_overflow_text:I
    const/4 v3, 1
    new-array v3, v3, [Ljava/lang/Object;
    const/4 v4, 0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationOverflowIconsView;->getChildCount()I
    move-result v5
    invoke-static { v5 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v5
    aput-object v5, v3, v4
    invoke-virtual { v1, v2, v3 }, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v1
  .line 73
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 75
    return-void
.end method

.method public addNotification(Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationData$Entry;)V
  .registers 6
  .prologue
  .line 59
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/StatusBarIconView;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationOverflowIconsView;->getContext()Landroid/content/Context;
    move-result-object v1
    const-string v2, ""
    iget-object v3, p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationData$Entry;->notification:Landroid/service/notification/StatusBarNotification;
  .line 60
    invoke-virtual { v3 }, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;
    move-result-object v3
    invoke-direct { v0, v1, v2, v3 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/StatusBarIconView;-><init>(Landroid/content/Context;Ljava/lang/String;Landroid/app/Notification;)V
  .line 61
    sget-object v1, Landroid/widget/ImageView$ScaleType;->CENTER_INSIDE:Landroid/widget/ImageView$ScaleType;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/StatusBarIconView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V
  .line 62
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationOverflowIconsView;->mIconSize:I
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationOverflowIconsView;->mIconSize:I
    invoke-virtual { p0, v0, v1, v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationOverflowIconsView;->addView(Landroid/view/View;II)V
  .line 63
    iget-object v1, p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationData$Entry;->icon:Lcom/techno/technoui/themes/lollipop/panel/statusbar/StatusBarIconView;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/StatusBarIconView;->getDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/StatusBarIconView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
  .line 64
    iget-object v1, p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationData$Entry;->notification:Landroid/service/notification/StatusBarNotification;
    invoke-virtual { v1 }, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;
    move-result-object v1
    invoke-direct { p0, v1, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationOverflowIconsView;->applyColor(Landroid/app/Notification;Lcom/techno/technoui/themes/lollipop/panel/statusbar/StatusBarIconView;)V
  .line 65
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationOverflowIconsView;->updateMoreText()V
  .line 66
    return-void
.end method

.method protected onFinishInflate()V
  .registers 3
  .prologue
  .line 47
    invoke-super { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/IconMerger;->onFinishInflate()V
  .line 48
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationOverflowIconsView;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/panel/NotificationColorUtil;->getInstance(Landroid/content/Context;)Lcom/techno/technoui/themes/lollipop/panel/NotificationColorUtil;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationOverflowIconsView;->mNotificationColorUtil:Lcom/techno/technoui/themes/lollipop/panel/NotificationColorUtil;
  .line 49
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationOverflowIconsView;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$color;->keyguard_overflow_content_color:I
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getColor(I)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationOverflowIconsView;->mTintColor:I
  .line 50
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationOverflowIconsView;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$dimen;->status_bar_icon_size:I
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationOverflowIconsView;->mIconSize:I
  .line 52
    return-void
.end method

.method public setMoreText(Landroid/widget/TextView;)V
  .registers 2
  .prologue
  .line 55
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/NotificationOverflowIconsView;->mMoreText:Landroid/widget/TextView;
  .line 56
    return-void
.end method
