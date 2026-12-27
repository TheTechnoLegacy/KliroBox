.class public final Lcom/techno/technoui/themes/common/statusbar/BatStyle;
.super Ljava/lang/Object;
.source "BatStyle.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;
  }
.end annotation

.method private constructor <init>()V
  .registers 1
  .prologue
  .line 24
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 25
    return-void
.end method

.method static dim(Landroid/view/View;)V
  .registers 4
  .prologue
    const/high16 v2, 0x3f800000
    const/high16 v1, 0x3f400000
  .line 70
    instance-of v0, p0, Landroid/widget/ImageView;
    if-eqz v0, :L2
    invoke-virtual { p0 }, Landroid/view/View;->getAlpha()F
    move-result v0
    cmpl-float v0, v0, v2
    if-nez v0, :L2
    instance-of v0, p0, Landroid/widget/ImageButton;
    if-nez v0, :L2
  .line 71
    invoke-virtual { p0, v1 }, Landroid/view/View;->setAlpha(F)V
  :L0
  .line 75
    instance-of v0, p0, Landroid/view/ViewGroup;
    if-eqz v0, :L3
  .line 76
    check-cast p0, Landroid/view/ViewGroup;
  .line 77
    const/4 v0, 0
  :L1
    invoke-virtual { p0 }, Landroid/view/ViewGroup;->getChildCount()I
    move-result v1
    if-ge v0, v1, :L3
  .line 78
    invoke-virtual { p0, v0 }, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;
    move-result-object v1
    invoke-static { v1 }, Lcom/techno/technoui/themes/common/statusbar/BatStyle;->dim(Landroid/view/View;)V
  .line 77
    add-int/lit8 v0, v0, 1
    goto :L1
  :L2
  .line 72
    instance-of v0, p0, Landroid/widget/TextView;
    if-eqz v0, :L0
    invoke-virtual { p0 }, Landroid/view/View;->getAlpha()F
    move-result v0
    cmpl-float v0, v0, v2
    if-nez v0, :L0
    invoke-virtual { p0 }, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v0
    instance-of v0, v0, Landroid/widget/LinearLayout;
    if-eqz v0, :L0
  .line 73
    invoke-virtual { p0, v1 }, Landroid/view/View;->setAlpha(F)V
    goto :L0
  :L3
  .line 81
    return-void
.end method

.method public static install(Landroid/view/View;)V
  .registers 5
  .prologue
  .line 29
    invoke-virtual { p0 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Class;->getName()Ljava/lang/String;
    move-result-object v0
    const-string v1, ".l."
    invoke-virtual { v0, v1 }, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v0
    if-nez v0, :L0
    invoke-virtual { p0 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Class;->getName()Ljava/lang/String;
    move-result-object v0
    const-string v1, ".keylimepie."
    invoke-virtual { v0, v1 }, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v0
    if-eqz v0, :L1
  :L0
  .line 31
    new-instance v0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$1;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/common/statusbar/BatStyle$1;-><init>(Landroid/view/View;)V
  .line 37
    invoke-virtual { p0, v0 }, Landroid/view/View;->post(Ljava/lang/Runnable;)Z
  .line 38
    const-wide/16 v2, 1500
    invoke-virtual { p0, v0, v2, v3 }, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z
  :L1
  .line 40
    new-instance v0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$2;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/common/statusbar/BatStyle$2;-><init>(Landroid/view/View;)V
    invoke-virtual { p0, v0 }, Landroid/view/View;->post(Ljava/lang/Runnable;)Z
  .line 66
    return-void
.end method

.method static undim(Landroid/view/View;)V
  .registers 5
  .prologue
    const/16 v3, 255
    const/high16 v2, 0x3f800000
  .line 84
    invoke-virtual { p0 }, Landroid/view/View;->getAlpha()F
    move-result v0
  .line 85
    const/4 v1, 0
    cmpl-float v1, v0, v1
    if-lez v1, :L0
    cmpg-float v0, v0, v2
    if-gez v0, :L0
  .line 86
    invoke-virtual { p0, v2 }, Landroid/view/View;->setAlpha(F)V
  :L0
  .line 88
    instance-of v0, p0, Landroid/widget/ImageView;
    if-eqz v0, :L1
    move-object v0, p0
  .line 89
    check-cast v0, Landroid/widget/ImageView;
  .line 90
    invoke-virtual { v0 }, Landroid/widget/ImageView;->getImageAlpha()I
    move-result v1
    if-ge v1, v3, :L1
  .line 91
    invoke-virtual { v0, v3 }, Landroid/widget/ImageView;->setImageAlpha(I)V
  :L1
  .line 94
    instance-of v0, p0, Landroid/view/ViewGroup;
    if-eqz v0, :L3
  .line 95
    check-cast p0, Landroid/view/ViewGroup;
  .line 96
    const/4 v0, 0
  :L2
    invoke-virtual { p0 }, Landroid/view/ViewGroup;->getChildCount()I
    move-result v1
    if-ge v0, v1, :L3
  .line 97
    invoke-virtual { p0, v0 }, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;
    move-result-object v1
    invoke-static { v1 }, Lcom/techno/technoui/themes/common/statusbar/BatStyle;->undim(Landroid/view/View;)V
  .line 96
    add-int/lit8 v0, v0, 1
    goto :L2
  :L3
  .line 100
    return-void
.end method
