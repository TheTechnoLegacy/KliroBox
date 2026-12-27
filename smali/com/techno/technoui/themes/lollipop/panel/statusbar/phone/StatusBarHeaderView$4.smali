.class public Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$4;
.super Ljava/lang/Object;
.implements Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$Callback;
.source "StatusBarHeaderView.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field private mScanState:Z

.field final synthetic this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;

.method constructor <init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;)V
  .registers 2
  .prologue
  .line 694
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$4;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method static synthetic access$600(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$4;Z)V
  .registers 2
  .prologue
  .line 694
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$4;->handleToggleStateChanged(Z)V
    return-void
.end method

.method static synthetic access$700(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$4;Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$DetailAdapter;)V
  .registers 2
  .prologue
  .line 694
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$4;->handleShowingDetail(Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$DetailAdapter;)V
    return-void
.end method

.method static synthetic access$800(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$4;Z)V
  .registers 2
  .prologue
  .line 694
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$4;->handleScanStateChanged(Z)V
    return-void
.end method

.method private handleScanStateChanged(Z)V
  .registers 5
  .prologue
  .line 732
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$4;->mScanState:Z
    if-ne v0, p1, :L1
  :L0
  .line 742
    return-void
  :L1
  .line 733
    iput-boolean p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$4;->mScanState:Z
  .line 734
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$4;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->access$1000(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;)Landroid/widget/ImageView;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    check-cast v0, Landroid/graphics/drawable/Animatable;
  .line 735
    if-eqz p1, :L2
  .line 736
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$4;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;
    invoke-static { v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->access$1000(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;)Landroid/widget/ImageView;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/widget/ImageView;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v1
    const/high16 v2, 0x3f800000
    invoke-virtual { v1, v2 }, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;
  .line 737
    invoke-interface { v0 }, Landroid/graphics/drawable/Animatable;->start()V
    goto :L0
  :L2
  .line 739
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$4;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;
    invoke-static { v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->access$1000(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;)Landroid/widget/ImageView;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/widget/ImageView;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v1
    const/4 v2, 0
    invoke-virtual { v1, v2 }, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;
  .line 740
    invoke-interface { v0 }, Landroid/graphics/drawable/Animatable;->stop()V
    goto :L0
.end method

.method private handleShowingDetail(Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$DetailAdapter;)V
  .registers 7
  .prologue
    const/4 v1, 1
    const/4 v2, 0
  .line 745
    if-eqz p1, :L6
    move v0, v1
  :L0
  .line 746
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$4;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;
    invoke-static { v3 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->access$1100(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;)Landroid/view/View;
    move-result-object v4
    if-nez v0, :L7
    move v3, v1
  :L1
    invoke-direct { p0, v4, v3 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$4;->transition(Landroid/view/View;Z)V
  .line 747
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$4;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;
    invoke-static { v3 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->access$1200(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;)Landroid/view/View;
    move-result-object v4
    if-nez v0, :L8
    move v3, v1
  :L2
    invoke-direct { p0, v4, v3 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$4;->transition(Landroid/view/View;Z)V
  .line 748
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$4;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;
    invoke-static { v3 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->access$1300(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;)Z
    move-result v3
    if-eqz v3, :L4
  .line 749
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$4;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;
    invoke-static { v3 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->access$1400(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;)Landroid/widget/TextView;
    move-result-object v4
    if-nez v0, :L9
    move v3, v1
  :L3
    invoke-direct { p0, v4, v3 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$4;->transition(Landroid/view/View;Z)V
  :L4
  .line 751
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$4;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;
    invoke-static { v3 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->access$1500(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;)Landroid/view/View;
    move-result-object v3
    invoke-direct { p0, v3, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$4;->transition(Landroid/view/View;Z)V
  .line 752
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$4;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;
    invoke-static { v3, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->access$1602(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;Z)Z
  .line 753
    if-eqz v0, :L11
  .line 754
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$4;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->access$1700(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;)Landroid/widget/TextView;
    move-result-object v0
    invoke-interface { p1 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$DetailAdapter;->getTitle()I
    move-result v3
    invoke-virtual { v0, v3 }, Landroid/widget/TextView;->setText(I)V
  .line 755
    invoke-interface { p1 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$DetailAdapter;->getToggleState()Ljava/lang/Boolean;
    move-result-object v0
  .line 756
    if-nez v0, :L10
  .line 757
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$4;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->access$900(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;)Landroid/widget/Switch;
    move-result-object v0
    const/4 v1, 4
    invoke-virtual { v0, v1 }, Landroid/widget/Switch;->setVisibility(I)V
  .line 758
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$4;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->access$1500(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;)Landroid/view/View;
    move-result-object v0
    invoke-virtual { v0, v2 }, Landroid/view/View;->setClickable(Z)V
  :L5
  .line 773
    return-void
  :L6
    move v0, v2
  .line 745
    goto :L0
  :L7
    move v3, v2
  .line 746
    goto :L1
  :L8
    move v3, v2
  .line 747
    goto :L2
  :L9
    move v3, v2
  .line 749
    goto :L3
  :L10
  .line 760
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$4;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;
    invoke-static { v3 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->access$900(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;)Landroid/widget/Switch;
    move-result-object v3
    invoke-virtual { v3, v2 }, Landroid/widget/Switch;->setVisibility(I)V
  .line 761
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$4;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;
    invoke-static { v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->access$900(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;)Landroid/widget/Switch;
    move-result-object v2
    invoke-virtual { v0 }, Ljava/lang/Boolean;->booleanValue()Z
    move-result v0
    invoke-virtual { v2, v0 }, Landroid/widget/Switch;->setChecked(Z)V
  .line 762
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$4;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->access$1500(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;)Landroid/view/View;
    move-result-object v0
    invoke-virtual { v0, v1 }, Landroid/view/View;->setClickable(Z)V
  .line 763
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$4;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->access$1500(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;)Landroid/view/View;
    move-result-object v0
    new-instance v1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$4$4;
    invoke-direct { v1, p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$4$4;-><init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$4;Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$DetailAdapter;)V
    invoke-virtual { v0, v1 }, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    goto :L5
  :L11
  .line 771
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$4;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->access$1500(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;)Landroid/view/View;
    move-result-object v0
    invoke-virtual { v0, v2 }, Landroid/view/View;->setClickable(Z)V
    goto :L5
.end method

.method private handleToggleStateChanged(Z)V
  .registers 3
  .prologue
  .line 728
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$4;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->access$900(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;)Landroid/widget/Switch;
    move-result-object v0
    invoke-virtual { v0, p1 }, Landroid/widget/Switch;->setChecked(Z)V
  .line 729
    return-void
.end method

.method private transition(Landroid/view/View;Z)V
  .registers 5
  .prologue
  .line 776
    if-eqz p2, :L0
  .line 777
    invoke-virtual { p1 }, Landroid/view/View;->bringToFront()V
  .line 778
    const/4 v0, 0
    invoke-virtual { p1, v0 }, Landroid/view/View;->setVisibility(I)V
  :L0
  .line 780
    invoke-virtual { p1 }, Landroid/view/View;->hasOverlappingRendering()Z
    move-result v0
    if-eqz v0, :L1
  .line 781
    invoke-virtual { p1 }, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/ViewPropertyAnimator;->withLayer()Landroid/view/ViewPropertyAnimator;
  :L1
  .line 783
    invoke-virtual { p1 }, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v1
  .line 784
    if-eqz p2, :L3
    const/high16 v0, 0x3f800000
  :L2
    invoke-virtual { v1, v0 }, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    new-instance v1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$4$5;
    invoke-direct { v1, p0, p2, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$4$5;-><init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$4;ZLandroid/view/View;)V
  .line 785
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
  .line 793
    invoke-virtual { v0 }, Landroid/view/ViewPropertyAnimator;->start()V
  .line 794
    return-void
  :L3
  .line 784
    const/4 v0, 0
    goto :L2
.end method

.method public onScanStateChanged(Z)V
  .registers 4
  .prologue
  .line 719
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$4;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;
    new-instance v1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$4$3;
    invoke-direct { v1, p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$4$3;-><init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$4;Z)V
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->post(Ljava/lang/Runnable;)Z
  .line 725
    return-void
.end method

.method public onShowingDetail(Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$DetailAdapter;)V
  .registers 4
  .prologue
  .line 709
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$4;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;
    new-instance v1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$4$2;
    invoke-direct { v1, p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$4$2;-><init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$4;Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$DetailAdapter;)V
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->post(Ljava/lang/Runnable;)Z
  .line 715
    return-void
.end method

.method public onToggleStateChanged(Z)V
  .registers 4
  .prologue
  .line 699
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$4;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;
    new-instance v1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$4$1;
    invoke-direct { v1, p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$4$1;-><init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView$4;Z)V
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/StatusBarHeaderView;->post(Ljava/lang/Runnable;)Z
  .line 705
    return-void
.end method
