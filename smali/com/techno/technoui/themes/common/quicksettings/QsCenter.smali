.class public final Lcom/techno/technoui/themes/common/quicksettings/QsCenter;
.super Ljava/lang/Object;
.source "QsCenter.java"

.method private constructor <init>()V
  .registers 1
  .prologue
  .line 10
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static text(Landroid/widget/TextView;)V
  .catch Ljava/lang/Throwable; { :L2 .. :L6 } :L7
  .registers 4
  .prologue
    const/4 v2, -1
  .line 13
    if-nez p0, :L1
  :L0
  .line 35
    return-void
  :L1
  .line 17
    const/16 v0, 49
  :L2
    invoke-virtual { p0, v0 }, Landroid/widget/TextView;->setGravity(I)V
  .line 18
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v1, 17
    if-lt v0, v1, :L3
  .line 19
    const/4 v0, 4
    invoke-virtual { p0, v0 }, Landroid/widget/TextView;->setTextAlignment(I)V
  :L3
  .line 21
    invoke-virtual { p0 }, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
  .line 22
    if-eqz v0, :L4
  .line 23
    iget v1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I
    if-eq v1, v2, :L4
  .line 24
    const/4 v1, -1
    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I
  .line 25
    invoke-virtual { p0, v0 }, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  :L4
  .line 28
    invoke-virtual { p0 }, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;
    move-result-object v0
    instance-of v0, v0, Landroid/widget/LinearLayout;
    if-eqz v0, :L5
  .line 29
    invoke-virtual { p0 }, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;
    move-result-object v0
    check-cast v0, Landroid/widget/LinearLayout;
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->setGravity(I)V
  :L5
  .line 31
    invoke-virtual { p0 }, Landroid/widget/TextView;->requestLayout()V
  :L6
    goto :L0
  :L7
  .line 32
    move-exception v0
    goto :L0
.end method

.method public static tile(Landroid/view/View;)V
  .registers 4
  .prologue
  .line 38
    instance-of v0, p0, Landroid/widget/LinearLayout;
    if-eqz v0, :L0
    move-object v0, p0
  .line 39
    check-cast v0, Landroid/widget/LinearLayout;
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->setGravity(I)V
  :L0
  .line 41
    instance-of v0, p0, Landroid/view/ViewGroup;
    if-eqz v0, :L3
  .line 42
    check-cast p0, Landroid/view/ViewGroup;
  .line 43
    const/4 v0, 0
    move v1, v0
  :L1
    invoke-virtual { p0 }, Landroid/view/ViewGroup;->getChildCount()I
    move-result v0
    if-ge v1, v0, :L3
  .line 44
    invoke-virtual { p0, v1 }, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;
    move-result-object v0
  .line 45
    instance-of v2, v0, Landroid/widget/TextView;
    if-eqz v2, :L2
  .line 46
    check-cast v0, Landroid/widget/TextView;
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/quicksettings/QsCenter;->text(Landroid/widget/TextView;)V
  :L2
  .line 43
    add-int/lit8 v0, v1, 1
    move v1, v0
    goto :L1
  :L3
  .line 50
    return-void
.end method
