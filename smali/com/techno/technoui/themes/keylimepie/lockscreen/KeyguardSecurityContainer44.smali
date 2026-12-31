.class public Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityContainer44;
.super Landroid/widget/FrameLayout;
.source "KeyguardSecurityContainer44.java"

.method public constructor <init>(Landroid/content/Context;)V
  .registers 4
  .prologue
    const/4 v1, 0
  .line 15
    const/4 v0, 0
    invoke-direct { p0, v1, v1, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityContainer44;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .line 16
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 4
  .prologue
  .line 11
    const/4 v0, 0
    invoke-direct { p0, p1, p2, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityContainer44;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .line 12
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .registers 4
  .prologue
  .line 19
    invoke-direct { p0, p1, p2, p3 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .line 20
    return-void
.end method

.method getFlipper()Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewFlipper44;
  .registers 4
  .prologue
  .line 23
    const/4 v0, 0
    move v1, v0
  :L0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityContainer44;->getChildCount()I
    move-result v0
    if-ge v1, v0, :L3
  .line 24
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityContainer44;->getChildAt(I)Landroid/view/View;
    move-result-object v0
  .line 25
    instance-of v2, v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewFlipper44;
    if-eqz v2, :L2
  .line 26
    check-cast v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewFlipper44;
  :L1
  .line 29
    return-object v0
  :L2
  .line 23
    add-int/lit8 v0, v1, 1
    move v1, v0
    goto :L0
  :L3
  .line 29
    const/4 v0, 0
    goto :L1
.end method

.method public hideBouncer(I)V
  .registers 3
  .prologue
  .line 40
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityContainer44;->getFlipper()Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewFlipper44;
    move-result-object v0
  .line 41
    if-eqz v0, :L0
  .line 42
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewFlipper44;->hideBouncer(I)V
  :L0
  .line 44
    return-void
.end method

.method public showBouncer(I)V
  .registers 3
  .prologue
  .line 33
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityContainer44;->getFlipper()Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewFlipper44;
    move-result-object v0
  .line 34
    if-eqz v0, :L0
  .line 35
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityViewFlipper44;->showBouncer(I)V
  :L0
  .line 37
    return-void
.end method
