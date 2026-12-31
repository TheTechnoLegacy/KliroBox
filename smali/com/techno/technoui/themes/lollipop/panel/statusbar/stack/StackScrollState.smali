.class public Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState;
.super Ljava/lang/Object;
.source "StackScrollState.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;
  }
.end annotation

.field private final static CHILD_NOT_FOUND_TAG:Ljava/lang/String; = "StackScrollStateNoSuchChild"

.field private final mClearAllTopPadding:I

.field private final mClipRect:Landroid/graphics/Rect;

.field private final mHostView:Landroid/view/ViewGroup;

.field private mStateMap:Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Map",
      "<",
      "Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;",
      "Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;",
      ">;"
    }
  .end annotation
.end field

.method public constructor <init>(Landroid/view/ViewGroup;)V
  .registers 4
  .prologue
  .line 46
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 43
    new-instance v0, Landroid/graphics/Rect;
    invoke-direct { v0 }, Landroid/graphics/Rect;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState;->mClipRect:Landroid/graphics/Rect;
  .line 47
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState;->mHostView:Landroid/view/ViewGroup;
  .line 48
    new-instance v0, Ljava/util/HashMap;
    invoke-direct { v0 }, Ljava/util/HashMap;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState;->mStateMap:Ljava/util/Map;
  .line 49
    invoke-virtual { p1 }, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$dimen;->clear_all_padding_top:I
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState;->mClearAllTopPadding:I
  .line 51
    return-void
.end method

.method private getNextChildNotGone(I)Landroid/view/View;
  .registers 7
  .prologue
  .line 216
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState;->mHostView:Landroid/view/ViewGroup;
    invoke-virtual { v0 }, Landroid/view/ViewGroup;->getChildCount()I
    move-result v2
  .line 217
    add-int/lit8 v0, p1, 1
    move v1, v0
  :L0
    if-ge v1, v2, :L3
  .line 218
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState;->mHostView:Landroid/view/ViewGroup;
    invoke-virtual { v0, v1 }, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;
    move-result-object v0
  .line 219
    invoke-virtual { v0 }, Landroid/view/View;->getVisibility()I
    move-result v3
    const/16 v4, 8
    if-eq v3, v4, :L2
  :L1
  .line 223
    return-object v0
  :L2
  .line 217
    add-int/lit8 v0, v1, 1
    move v1, v0
    goto :L0
  :L3
  .line 223
    const/4 v0, 0
    goto :L1
.end method

.method private updateChildClip(Landroid/view/View;II)V
  .registers 7
  .prologue
  .line 197
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState;->mClipRect:Landroid/graphics/Rect;
    const/4 v1, 0
  .line 199
    invoke-virtual { p1 }, Landroid/view/View;->getWidth()I
    move-result v2
  .line 197
    invoke-virtual { v0, v1, p3, v2, p2 }, Landroid/graphics/Rect;->set(IIII)V
  .line 201
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState;->mClipRect:Landroid/graphics/Rect;
    invoke-virtual { p1, v0 }, Landroid/view/View;->setClipBounds(Landroid/graphics/Rect;)V
  .line 202
    return-void
.end method

.method public apply()V
  .registers 20
  .prologue
  .line 87
    move-object/from16 v0, p0
    iget-object v2, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState;->mHostView:Landroid/view/ViewGroup;
    invoke-virtual { v2 }, Landroid/view/ViewGroup;->getChildCount()I
    move-result v12
  .line 88
    const/4 v2, 0
    move v11, v2
  :L0
    if-ge v11, v12, :L31
  .line 89
    move-object/from16 v0, p0
    iget-object v2, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState;->mHostView:Landroid/view/ViewGroup;
    invoke-virtual { v2, v11 }, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;
    move-result-object v3
    check-cast v3, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;
  .line 90
    move-object/from16 v0, p0
    iget-object v2, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState;->mStateMap:Ljava/util/Map;
    invoke-interface { v2, v3 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v2
    move-object v10, v2
    check-cast v10, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;
  .line 91
    if-nez v10, :L2
  .line 92
    const-string v2, "StackScrollStateNoSuchChild"
    const-string v3, "No child state was found when applying this state to the hostView"
    invoke-static { v2, v3 }, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I
  :L1
  .line 88
    add-int/lit8 v2, v11, 1
    move v11, v2
    goto :L0
  :L2
  .line 96
    iget-boolean v2, v10, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->gone:Z
    if-nez v2, :L1
  .line 97
    invoke-virtual { v3 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->getAlpha()F
    move-result v5
  .line 98
    invoke-virtual { v3 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->getTranslationY()F
    move-result v6
  .line 99
    invoke-virtual { v3 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->getTranslationX()F
    move-result v7
  .line 100
    invoke-virtual { v3 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->getTranslationZ()F
    move-result v8
  .line 101
    invoke-virtual { v3 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->getScaleX()F
    move-result v9
  .line 102
    invoke-virtual { v3 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->getActualHeight()I
    move-result v13
  .line 103
    iget v14, v10, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->alpha:F
  .line 104
    iget v15, v10, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->yTranslation:F
  .line 105
    iget v0, v10, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->zTranslation:F
    move/from16 v16, v0
  .line 106
    iget v0, v10, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->scale:F
    move/from16 v17, v0
  .line 107
    iget v0, v10, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->height:I
    move/from16 v18, v0
  .line 108
    const/4 v2, 0
    cmpl-float v2, v14, v2
    if-nez v2, :L16
    const/4 v2, 1
    move v4, v2
  :L3
  .line 109
    cmpl-float v2, v5, v14
    if-eqz v2, :L8
    const/4 v2, 0
    cmpl-float v2, v7, v2
    if-nez v2, :L8
  .line 111
    const/high16 v2, 0x3f800000
    cmpl-float v2, v14, v2
    if-nez v2, :L17
    const/4 v2, 1
  :L4
  .line 112
    if-nez v4, :L18
    if-nez v2, :L18
    const/4 v2, 1
  :L5
  .line 113
    invoke-virtual { v3 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->getLayerType()I
    move-result v5
  .line 114
    if-eqz v2, :L19
  .line 115
    const/4 v2, 2
  :L6
  .line 117
    if-eq v5, v2, :L7
  .line 118
    const/4 v5, 0
    invoke-virtual { v3, v2, v5 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->setLayerType(ILandroid/graphics/Paint;)V
  :L7
  .line 122
    invoke-virtual { v3, v14 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->setAlpha(F)V
  :L8
  .line 126
    invoke-virtual { v3 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->getVisibility()I
    move-result v5
  .line 127
    if-eqz v4, :L20
    const/4 v2, 4
  :L9
  .line 128
    if-eq v2, v5, :L10
  .line 129
    invoke-virtual { v3, v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->setVisibility(I)V
  :L10
  .line 133
    cmpl-float v2, v6, v15
    if-eqz v2, :L11
  .line 134
    invoke-virtual { v3, v15 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->setTranslationY(F)V
  :L11
  .line 138
    cmpl-float v2, v8, v16
    if-eqz v2, :L12
  .line 139
    move/from16 v0, v16
    invoke-virtual { v3, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->setTranslationZ(F)V
  :L12
  .line 143
    cmpl-float v2, v9, v17
    if-eqz v2, :L13
  .line 144
    move/from16 v0, v17
    invoke-virtual { v3, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->setScaleX(F)V
  .line 145
    move/from16 v0, v17
    invoke-virtual { v3, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->setScaleY(F)V
  :L13
  .line 149
    move/from16 v0, v18
    if-eq v13, v0, :L14
  .line 150
    const/4 v2, 0
    move/from16 v0, v18
    invoke-virtual { v3, v0, v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->setActualHeight(IZ)V
  :L14
  .line 154
    iget-boolean v2, v10, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->dimmed:Z
    const/4 v4, 0
    invoke-virtual { v3, v2, v4 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->setDimmed(ZZ)V
  .line 157
    iget-boolean v2, v10, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->dark:Z
    const/4 v4, 0
    const-wide/16 v6, 0
    invoke-virtual { v3, v2, v4, v6, v7 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->setDark(ZZJ)V
  .line 160
    iget-boolean v4, v10, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->hideSensitive:Z
    const/4 v5, 0
    const-wide/16 v6, 0
    const-wide/16 v8, 0
    invoke-virtual/range { v3 .. v9 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->setHideSensitive(ZZJJ)V
  .line 164
    iget-boolean v2, v10, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->belowSpeedBump:Z
    invoke-virtual { v3, v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->setBelowSpeedBump(Z)V
  .line 167
    invoke-virtual { v3 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->getClipTopAmount()I
    move-result v2
    int-to-float v2, v2
  .line 168
    iget v4, v10, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->clipTopAmount:I
    int-to-float v4, v4
    cmpl-float v2, v2, v4
    if-eqz v2, :L15
  .line 169
    iget v2, v10, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->clipTopAmount:I
    invoke-virtual { v3, v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->setClipTopAmount(I)V
  :L15
  .line 171
    iget v2, v10, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->topOverLap:I
    move-object/from16 v0, p0
    move/from16 v1, v18
    invoke-direct { v0, v3, v1, v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState;->updateChildClip(Landroid/view/View;II)V
  .line 173
    instance-of v2, v3, Lcom/techno/technoui/themes/lollipop/panel/statusbar/SpeedBumpView;
    if-eqz v2, :L21
    move-object v4, v3
  .line 174
    check-cast v4, Lcom/techno/technoui/themes/lollipop/panel/statusbar/SpeedBumpView;
    const-wide/16 v6, 0
    move-object/from16 v2, p0
    move v3, v11
    move-object v5, v10
    invoke-virtual/range { v2 .. v7 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState;->performSpeedBumpAnimation(ILcom/techno/technoui/themes/lollipop/panel/statusbar/SpeedBumpView;Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;J)V
    goto/16 :L1
  :L16
  .line 108
    const/4 v2, 0
    move v4, v2
    goto/16 :L3
  :L17
  .line 111
    const/4 v2, 0
    goto/16 :L4
  :L18
  .line 112
    const/4 v2, 0
    goto/16 :L5
  :L19
  .line 116
    const/4 v2, 0
    goto/16 :L6
  :L20
  .line 127
    const/4 v2, 0
    goto/16 :L9
  :L21
  .line 175
    instance-of v2, v3, Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissView;
    if-eqz v2, :L26
  .line 176
    check-cast v3, Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissView;
  .line 177
    iget v2, v10, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->topOverLap:I
    move-object/from16 v0, p0
    iget v4, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState;->mClearAllTopPadding:I
    if-ge v2, v4, :L24
    const/4 v2, 1
  :L22
  .line 178
    if-eqz v2, :L25
    invoke-virtual { v3 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissView;->willBeGone()Z
    move-result v2
    if-nez v2, :L25
    const/4 v2, 1
  :L23
    invoke-virtual { v3, v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/DismissView;->performVisibilityAnimation(Z)V
    goto/16 :L1
  :L24
  .line 177
    const/4 v2, 0
    goto :L22
  :L25
  .line 178
    const/4 v2, 0
    goto :L23
  :L26
  .line 179
    instance-of v2, v3, Lcom/techno/technoui/themes/lollipop/panel/statusbar/EmptyShadeView;
    if-eqz v2, :L1
  .line 180
    check-cast v3, Lcom/techno/technoui/themes/lollipop/panel/statusbar/EmptyShadeView;
  .line 181
    iget v2, v10, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->topOverLap:I
    if-gtz v2, :L29
    const/4 v2, 1
  :L27
  .line 182
    if-eqz v2, :L30
  .line 183
    invoke-virtual { v3 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/EmptyShadeView;->willBeGone()Z
    move-result v2
    if-nez v2, :L30
    const/4 v2, 1
  :L28
  .line 182
    invoke-virtual { v3, v2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/EmptyShadeView;->performVisibilityAnimation(Z)V
    goto/16 :L1
  :L29
  .line 181
    const/4 v2, 0
    goto :L27
  :L30
  .line 183
    const/4 v2, 0
    goto :L28
  :L31
  .line 187
    return-void
.end method

.method public getHostView()Landroid/view/ViewGroup;
  .registers 2
  .prologue
  .line 54
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState;->mHostView:Landroid/view/ViewGroup;
    return-object v0
.end method

.method public getViewStateForView(Landroid/view/View;)Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;
  .registers 3
  .prologue
  .line 75
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState;->mStateMap:Ljava/util/Map;
    invoke-interface { v0, p1 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;
    return-object v0
.end method

.method public performSpeedBumpAnimation(ILcom/techno/technoui/themes/lollipop/panel/statusbar/SpeedBumpView;Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;J)V
  .registers 10
  .prologue
  .line 206
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState;->getNextChildNotGone(I)Landroid/view/View;
    move-result-object v0
  .line 207
    if-eqz v0, :L1
  .line 208
    iget v1, p3, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->yTranslation:F
    iget v2, p3, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->height:I
    div-int/lit8 v2, v2, 2
    int-to-float v2, v2
    add-float/2addr v1, v2
  .line 209
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState;->getViewStateForView(Landroid/view/View;)Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;
    move-result-object v0
  .line 210
    iget v0, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->yTranslation:F
    cmpl-float v0, v0, v1
    if-lez v0, :L2
    const/4 v0, 1
  :L0
  .line 211
    const/4 v1, 0
    invoke-virtual { p2, v0, p4, p5, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/SpeedBumpView;->animateDivider(ZJLjava/lang/Runnable;)V
  :L1
  .line 213
    return-void
  :L2
  .line 210
    const/4 v0, 0
    goto :L0
.end method

.method public removeViewStateForView(Landroid/view/View;)V
  .registers 3
  .prologue
  .line 79
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState;->mStateMap:Ljava/util/Map;
    invoke-interface { v0, p1 }, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;
  .line 80
    return-void
.end method

.method public resetViewStates()V
  .registers 7
  .prologue
    const/4 v2, 0
  .line 58
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState;->mHostView:Landroid/view/ViewGroup;
    invoke-virtual { v0 }, Landroid/view/ViewGroup;->getChildCount()I
    move-result v4
    move v3, v2
  :L0
  .line 59
    if-ge v3, v4, :L4
  .line 60
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState;->mHostView:Landroid/view/ViewGroup;
    invoke-virtual { v0, v3 }, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;
  .line 61
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState;->mStateMap:Ljava/util/Map;
    invoke-interface { v1, v0 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;
  .line 62
    if-nez v1, :L1
  .line 63
    new-instance v1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;
    invoke-direct { v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;-><init>()V
  .line 64
    iget-object v5, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState;->mStateMap:Ljava/util/Map;
    invoke-interface { v5, v0, v1 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L1
  .line 67
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->getIntrinsicHeight()I
    move-result v5
    iput v5, v1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->height:I
  .line 68
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->getVisibility()I
    move-result v0
    const/16 v5, 8
    if-ne v0, v5, :L3
    const/4 v0, 1
  :L2
    iput-boolean v0, v1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->gone:Z
  .line 69
    const/high16 v0, 0x3f800000
    iput v0, v1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->alpha:F
  .line 70
    const/4 v0, -1
    iput v0, v1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollState$ViewState;->notGoneIndex:I
  .line 59
    add-int/lit8 v0, v3, 1
    move v3, v0
    goto :L0
  :L3
    move v0, v2
  .line 68
    goto :L2
  :L4
  .line 72
    return-void
.end method
