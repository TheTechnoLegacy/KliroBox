.class public Lcom/techno/technoui/themes/keylimepie/recents/FirstFrameAnimatorHelper44$1;
.super Ljava/lang/Object;
.implements Landroid/view/ViewTreeObserver$OnDrawListener;
.source "FirstFrameAnimatorHelper44.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/keylimepie/recents/FirstFrameAnimatorHelper44;->initializeDrawListener(Landroid/view/View;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field private mTime:J

.method constructor <init>()V
  .registers 3
  .prologue
  .line 53
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 54
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v0
    iput-wide v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/FirstFrameAnimatorHelper44$1;->mTime:J
    return-void
.end method

.method public onDraw()V
  .registers 1
  .prologue
  .line 56
    invoke-static { }, Lcom/techno/technoui/themes/keylimepie/recents/FirstFrameAnimatorHelper44;->access$008()J
  .line 62
    return-void
.end method
