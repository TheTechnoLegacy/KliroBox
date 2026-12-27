.class public Lcom/techno/technoui/themes/keylimepie/notification/KkScroll;
.super Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;
.source "KkScroll.java"

.field private final ex:Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;

.method public constructor <init>(Landroid/content/Context;)V
  .registers 3
  .prologue
  .line 7
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;-><init>(Landroid/content/Context;)V
    new-instance v0, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;
    invoke-direct { v0, p0, p1 }, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;-><init>(Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;Landroid/content/Context;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScroll;->ex:Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;
    return-void
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 3
  .prologue
  .line 9
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScroll;->ex:Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->onIntercept(Landroid/view/MotionEvent;)Z
    move-result v0
    if-eqz v0, :L1
    const/4 v0, 1
  :L0
  .line 10
    return v0
  :L1
    invoke-super { p0, p1 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    move-result v0
    goto :L0
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 3
  .prologue
  .line 13
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkScroll;->ex:Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/keylimepie/notification/KkExpander;->onTouch(Landroid/view/MotionEvent;)Z
    move-result v0
    if-eqz v0, :L1
    const/4 v0, 1
  :L0
  .line 14
    return v0
  :L1
    invoke-super { p0, p1 }, Lcom/techno/technoui/themes/keylimepie/notification/KkScrollView;->onTouchEvent(Landroid/view/MotionEvent;)Z
    move-result v0
    goto :L0
.end method
