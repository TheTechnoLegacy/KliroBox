.class public final Lcom/techno/technoui/themes/lollipop/panel/NotificationColorUtil;
.super Ljava/lang/Object;
.source "NotificationColorUtil.java"

.method public constructor <init>()V
  .registers 1
  .prologue
  .line 10
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static getInstance(Landroid/content/Context;)Lcom/techno/technoui/themes/lollipop/panel/NotificationColorUtil;
  .registers 2
  .prologue
  .line 11
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/NotificationColorUtil;
    invoke-direct { v0 }, Lcom/techno/technoui/themes/lollipop/panel/NotificationColorUtil;-><init>()V
    return-object v0
.end method

.method public isGrayscaleIcon(Landroid/graphics/drawable/Drawable;)Z
  .registers 3
  .prologue
  .line 12
    const/4 v0, 1
    return v0
.end method
