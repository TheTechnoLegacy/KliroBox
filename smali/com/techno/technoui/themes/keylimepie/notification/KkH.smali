.class public final Lcom/techno/technoui/themes/keylimepie/notification/KkH;
.super Ljava/lang/Object;
.source "KkH.java"

.field static wspec:I

.method private constructor <init>()V
  .registers 1
  .prologue
  .line 9
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 10
    return-void
.end method

.method public static h(Landroid/view/View;I)I
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L3
  .registers 6
  :L0
  .prologue
  .line 21
    instance-of v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkTpl$Exp;
    if-eqz v1, :L2
    move-object v0, p0
    check-cast v0, Lcom/techno/technoui/themes/keylimepie/notification/KkTpl$Exp;
    move-object v1, v0
    invoke-interface { v1 }, Lcom/techno/technoui/themes/keylimepie/notification/KkTpl$Exp;->wantsExpanded()Z
    move-result v1
    if-eqz v1, :L2
    sget v1, Lcom/techno/technoui/themes/keylimepie/notification/KkH;->wspec:I
    if-eqz v1, :L2
  .line 22
    sget v1, Lcom/techno/technoui/themes/keylimepie/notification/KkH;->wspec:I
    const/4 v2, 0
    const/4 v3, 0
    invoke-static { v2, v3 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v2
    invoke-virtual { p0, v1, v2 }, Landroid/view/View;->measure(II)V
  .line 23
    invoke-virtual { p0 }, Landroid/view/View;->getMeasuredHeight()I
    move-result v1
    invoke-static { p1, v1 }, Ljava/lang/Math;->max(II)I
  :L1
    move-result p1
  :L2
  .line 27
    return p1
  :L3
  .line 25
    move-exception v1
    goto :L2
.end method

.method public static refresh(Landroid/view/ViewGroup;I)V
  .registers 3
  .prologue
  .line 58
    instance-of v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout;
    if-eqz v0, :L0
  .line 60
    invoke-virtual { p0 }, Landroid/view/ViewGroup;->requestLayout()V
  :L0
  .line 62
    return-void
.end method

.method public static total(Landroid/view/ViewGroup;ILjava/util/HashMap;)I
  .registers 8
  .prologue
    const/4 v1, 0
  .line 31
    move v0, v1
    move v2, v1
  :L0
  .line 32
    invoke-virtual { p0 }, Landroid/view/ViewGroup;->getChildCount()I
    move-result v1
    if-ge v0, v1, :L3
  .line 33
    invoke-virtual { p0, v0 }, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;
    move-result-object v1
  .line 34
    invoke-virtual { v1 }, Landroid/view/View;->getVisibility()I
    move-result v3
    const/16 v4, 8
    if-eq v3, v4, :L4
    invoke-virtual { p2, v1 }, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :L2
    move v1, v2
  :L1
  .line 32
    add-int/lit8 v0, v0, 1
    move v2, v1
    goto :L0
  :L2
  .line 37
    invoke-static { v1, p1 }, Lcom/techno/technoui/themes/keylimepie/notification/KkH;->h(Landroid/view/View;I)I
    move-result v1
    add-int/2addr v2, v1
    move v1, v2
    goto :L1
  :L3
  .line 39
    return v2
  :L4
    move v1, v2
    goto :L1
.end method

.method public static upd(Landroid/view/ViewGroup;Ljava/util/HashMap;)V
  .registers 8
  .prologue
    const/4 v2, 0
  .line 44
    const/4 v0, 1
    move v1, v2
    move v3, v0
  :L0
  .line 45
    invoke-virtual { p0 }, Landroid/view/ViewGroup;->getChildCount()I
    move-result v0
    if-ge v1, v0, :L4
  .line 46
    invoke-virtual { p0, v1 }, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;
    move-result-object v0
  .line 47
    invoke-virtual { v0 }, Landroid/view/View;->getVisibility()I
    move-result v4
    const/16 v5, 8
    if-eq v4, v5, :L1
    invoke-virtual { p1, v0 }, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z
    move-result v4
    if-eqz v4, :L2
  :L1
  .line 45
    add-int/lit8 v0, v1, 1
    move v1, v0
    goto :L0
  :L2
  .line 50
    instance-of v4, v0, Lcom/techno/technoui/themes/keylimepie/notification/KkTpl$Exp;
    if-eqz v4, :L3
  .line 51
    check-cast v0, Lcom/techno/technoui/themes/keylimepie/notification/KkTpl$Exp;
    invoke-interface { v0, v3 }, Lcom/techno/technoui/themes/keylimepie/notification/KkTpl$Exp;->autoExpand(Z)V
  :L3
    move v3, v2
  .line 53
    goto :L1
  :L4
  .line 55
    return-void
.end method

.method public static w(I)V
  .registers 1
  .prologue
  .line 15
    sput p0, Lcom/techno/technoui/themes/keylimepie/notification/KkH;->wspec:I
  .line 16
    return-void
.end method
