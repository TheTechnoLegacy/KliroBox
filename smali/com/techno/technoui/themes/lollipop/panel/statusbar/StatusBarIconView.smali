.class public Lcom/techno/technoui/themes/lollipop/panel/statusbar/StatusBarIconView;
.super Landroid/widget/ImageView;
.source "StatusBarIconView.java"

.field private notification:Landroid/app/Notification;

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 3
  .prologue
  .line 12
    invoke-direct { p0, p1, p2 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Landroid/app/Notification;)V
  .registers 5
  .prologue
  .line 13
    invoke-direct { p0, p1 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
    iput-object p3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/StatusBarIconView;->notification:Landroid/app/Notification;
    sget-object v0, Landroid/widget/ImageView$ScaleType;->CENTER:Landroid/widget/ImageView$ScaleType;
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/StatusBarIconView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V
    return-void
.end method

.method public getNotification()Landroid/app/Notification;
  .registers 2
  .prologue
  .line 14
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/StatusBarIconView;->notification:Landroid/app/Notification;
    return-object v0
.end method
