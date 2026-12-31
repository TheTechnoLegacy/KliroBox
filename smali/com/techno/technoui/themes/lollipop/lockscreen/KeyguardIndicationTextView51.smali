.class public Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardIndicationTextView51;
.super Landroid/widget/TextView;
.source "KeyguardIndicationTextView51.java"

.method public constructor <init>(Landroid/content/Context;)V
  .registers 2
  .prologue
  .line 31
    invoke-direct { p0, p1 }, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
  .line 32
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 3
  .prologue
  .line 35
    invoke-direct { p0, p1, p2 }, Landroid/widget/TextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 36
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .registers 4
  .prologue
  .line 39
    invoke-direct { p0, p1, p2, p3 }, Landroid/widget/TextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .line 40
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
  .registers 5
  .prologue
  .line 44
    invoke-direct { p0, p1, p2, p3, p4 }, Landroid/widget/TextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
  .line 45
    return-void
.end method

.method public switchIndication(I)V
  .registers 3
  .prologue
  .line 67
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardIndicationTextView51;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0, p1 }, Landroid/content/res/Resources;->getText(I)Ljava/lang/CharSequence;
    move-result-object v0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardIndicationTextView51;->switchIndication(Ljava/lang/CharSequence;)V
  .line 68
    return-void
.end method

.method public switchIndication(Ljava/lang/CharSequence;)V
  .registers 3
  .prologue
  .line 55
    invoke-static { p1 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    if-eqz v0, :L1
  .line 56
    const/4 v0, 4
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardIndicationTextView51;->setVisibility(I)V
  :L0
  .line 61
    return-void
  :L1
  .line 58
    const/4 v0, 0
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardIndicationTextView51;->setVisibility(I)V
  .line 59
    invoke-virtual { p0, p1 }, Lcom/techno/technoui/themes/lollipop/lockscreen/KeyguardIndicationTextView51;->setText(Ljava/lang/CharSequence;)V
    goto :L0
.end method
