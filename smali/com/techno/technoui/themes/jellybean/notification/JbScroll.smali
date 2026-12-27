.class public Lcom/techno/technoui/themes/jellybean/notification/JbScroll;
.super Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;
.source "JbScroll.java"

.field private final ex:Lcom/techno/technoui/themes/jellybean/notification/JbExpander;

.method public constructor <init>(Landroid/content/Context;)V
  .registers 3
  .prologue
  .line 7
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;-><init>(Landroid/content/Context;)V
    new-instance v0, Lcom/techno/technoui/themes/jellybean/notification/JbExpander;
    invoke-direct { v0, p0, p1 }, Lcom/techno/technoui/themes/jellybean/notification/JbExpander;-><init>(Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;Landroid/content/Context;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScroll;->ex:Lcom/techno/technoui/themes/jellybean/notification/JbExpander;
    return-void
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 3
  .prologue
  .line 9
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScroll;->ex:Lcom/techno/technoui/themes/jellybean/notification/JbExpander;
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/jellybean/notification/JbExpander;->onIntercept(Landroid/view/MotionEvent;)Z
    move-result v0
    if-eqz v0, :L1
    const/4 v0, 1
  :L0
  .line 10
    return v0
  :L1
    invoke-super { p0, p1 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    move-result v0
    goto :L0
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 3
  .prologue
  .line 13
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbScroll;->ex:Lcom/techno/technoui/themes/jellybean/notification/JbExpander;
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/jellybean/notification/JbExpander;->onTouch(Landroid/view/MotionEvent;)Z
    move-result v0
    if-eqz v0, :L1
    const/4 v0, 1
  :L0
  .line 14
    return v0
  :L1
    invoke-super { p0, p1 }, Lcom/techno/technoui/themes/jellybean/notification/JbScrollView;->onTouchEvent(Landroid/view/MotionEvent;)Z
    move-result v0
    goto :L0
.end method
