.class public Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AmbientState;
.super Ljava/lang/Object;
.source "AmbientState.java"

.field private mActivatedChild:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;

.field private mDark:Z

.field private mDimmed:Z

.field private mDraggedViews:Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/ArrayList",
      "<",
      "Landroid/view/View;",
      ">;"
    }
  .end annotation
.end field

.field private mHideSensitive:Z

.field private mOverScrollBottomAmount:F

.field private mOverScrollTopAmount:F

.field private mScrollY:I

.field private mSpeedBumpIndex:I

.method public constructor <init>()V
  .registers 2
  .prologue
  .line 27
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 28
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AmbientState;->mDraggedViews:Ljava/util/ArrayList;
  .line 34
    const/4 v0, -1
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AmbientState;->mSpeedBumpIndex:I
    return-void
.end method

.method public getActivatedChild()Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;
  .registers 2
  .prologue
  .line 96
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AmbientState;->mActivatedChild:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;
    return-object v0
.end method

.method public getDraggedViews()Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/ArrayList",
      "<",
      "Landroid/view/View;",
      ">;"
    }
  .end annotation
  .registers 2
  .prologue
  .line 55
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AmbientState;->mDraggedViews:Ljava/util/ArrayList;
    return-object v0
.end method

.method public getOverScrollAmount(Z)F
  .registers 3
  .prologue
  .line 108
    if-eqz p1, :L1
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AmbientState;->mOverScrollTopAmount:F
  :L0
    return v0
  :L1
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AmbientState;->mOverScrollBottomAmount:F
    goto :L0
.end method

.method public getScrollY()I
  .registers 2
  .prologue
  .line 39
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AmbientState;->mScrollY:I
    return v0
.end method

.method public getSpeedBumpIndex()I
  .registers 2
  .prologue
  .line 112
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AmbientState;->mSpeedBumpIndex:I
    return v0
.end method

.method public isDark()Z
  .registers 2
  .prologue
  .line 88
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AmbientState;->mDark:Z
    return v0
.end method

.method public isDimmed()Z
  .registers 2
  .prologue
  .line 84
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AmbientState;->mDimmed:Z
    return v0
.end method

.method public isHideSensitive()Z
  .registers 2
  .prologue
  .line 92
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AmbientState;->mHideSensitive:Z
    return v0
.end method

.method public onBeginDrag(Landroid/view/View;)V
  .registers 3
  .prologue
  .line 47
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AmbientState;->mDraggedViews:Ljava/util/ArrayList;
    invoke-virtual { v0, p1 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  .line 48
    return-void
.end method

.method public onDragFinished(Landroid/view/View;)V
  .registers 3
  .prologue
  .line 51
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AmbientState;->mDraggedViews:Ljava/util/ArrayList;
    invoke-virtual { v0, p1 }, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z
  .line 52
    return-void
.end method

.method public setActivatedChild(Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;)V
  .registers 2
  .prologue
  .line 80
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AmbientState;->mActivatedChild:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ActivatableNotificationView;
  .line 81
    return-void
.end method

.method public setDark(Z)V
  .registers 2
  .prologue
  .line 68
    iput-boolean p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AmbientState;->mDark:Z
  .line 69
    return-void
.end method

.method public setDimmed(Z)V
  .registers 2
  .prologue
  .line 63
    iput-boolean p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AmbientState;->mDimmed:Z
  .line 64
    return-void
.end method

.method public setHideSensitive(Z)V
  .registers 2
  .prologue
  .line 72
    iput-boolean p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AmbientState;->mHideSensitive:Z
  .line 73
    return-void
.end method

.method public setOverScrollAmount(FZ)V
  .registers 3
  .prologue
  .line 100
    if-eqz p2, :L1
  .line 101
    iput p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AmbientState;->mOverScrollTopAmount:F
  :L0
  .line 105
    return-void
  :L1
  .line 103
    iput p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AmbientState;->mOverScrollBottomAmount:F
    goto :L0
.end method

.method public setScrollY(I)V
  .registers 2
  .prologue
  .line 43
    iput p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AmbientState;->mScrollY:I
  .line 44
    return-void
.end method

.method public setSpeedBumpIndex(I)V
  .registers 2
  .prologue
  .line 116
    iput p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AmbientState;->mSpeedBumpIndex:I
  .line 117
    return-void
.end method
