.class public Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardLinearLayout44;
.super Landroid/widget/LinearLayout;
.source "KeyguardLinearLayout44.java"

.field mTopChild:I

.method public constructor <init>(Landroid/content/Context;)V
  .registers 4
  .prologue
  .line 30
    const/4 v0, 0
    const/4 v1, 0
    invoke-direct { p0, p1, v0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardLinearLayout44;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .line 31
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 4
  .prologue
  .line 34
    const/4 v0, 0
    invoke-direct { p0, p1, p2, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardLinearLayout44;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .line 35
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .registers 5
  .prologue
  .line 38
    invoke-direct { p0, p1, p2, p3 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .line 27
    const/4 v0, 0
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardLinearLayout44;->mTopChild:I
  .line 39
    return-void
.end method

.method public setTopChild(Landroid/view/View;)V
  .registers 3
  .prologue
  .line 42
    invoke-virtual { p0, p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardLinearLayout44;->indexOfChild(Landroid/view/View;)I
    move-result v0
  .line 43
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardLinearLayout44;->mTopChild:I
  .line 44
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardLinearLayout44;->invalidate()V
  .line 45
    return-void
.end method
