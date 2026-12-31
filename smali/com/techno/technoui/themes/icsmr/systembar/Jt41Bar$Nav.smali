.class final Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$Nav;
.super Landroid/widget/LinearLayout;
.source "Jt41Bar.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 26
  name = "Nav"
.end annotation

.method constructor <init>(Landroid/content/Context;)V
  .registers 3
  .prologue
    const/4 v0, 0
  .line 169
    invoke-direct { p0, p1 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
  .line 170
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$Nav;->setClipChildren(Z)V
  .line 171
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$Nav;->setClipToPadding(Z)V
  .line 172
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$Nav;->setMotionEventSplittingEnabled(Z)V
  .line 173
    return-void
.end method

.method protected onDetachedFromWindow()V
  .registers 1
  .prologue
  .line 187
    invoke-super { p0 }, Landroid/widget/LinearLayout;->onDetachedFromWindow()V
  .line 188
    invoke-static { p0 }, Lcom/techno/technoui/themes/common/assist/AssistHost;->detached(Landroid/widget/LinearLayout;)V
  .line 189
    return-void
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 3
  .prologue
  .line 177
    invoke-static { p0, p1 }, Lcom/techno/technoui/themes/common/assist/AssistHost;->intercept(Landroid/widget/LinearLayout;Landroid/view/MotionEvent;)Z
    move-result v0
    return v0
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 3
  .prologue
  .line 182
    invoke-static { p0, p1 }, Lcom/techno/technoui/themes/common/assist/AssistHost;->touch(Landroid/widget/LinearLayout;Landroid/view/MotionEvent;)Z
    move-result v0
    return v0
.end method
