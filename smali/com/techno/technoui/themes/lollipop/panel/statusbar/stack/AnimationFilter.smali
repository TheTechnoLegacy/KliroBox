.class public Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;
.super Ljava/lang/Object;
.source "AnimationFilter.java"

.field animateAlpha:Z

.field animateDark:Z

.field animateDimmed:Z

.field animateHeight:Z

.field animateHideSensitive:Z

.field animateScale:Z

.field animateTopInset:Z

.field animateY:Z

.field animateZ:Z

.field darkAnimationOriginIndex:I

.field hasDarkEvent:Z

.field hasDelays:Z

.field hasGoToFullShadeEvent:Z

.method public constructor <init>()V
  .registers 1
  .prologue
  .line 24
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method private combineFilter(Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;)V
  .registers 4
  .prologue
  .line 113
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->animateAlpha:Z
    iget-boolean v1, p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->animateAlpha:Z
    or-int/2addr v0, v1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->animateAlpha:Z
  .line 114
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->animateY:Z
    iget-boolean v1, p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->animateY:Z
    or-int/2addr v0, v1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->animateY:Z
  .line 115
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->animateZ:Z
    iget-boolean v1, p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->animateZ:Z
    or-int/2addr v0, v1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->animateZ:Z
  .line 116
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->animateScale:Z
    iget-boolean v1, p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->animateScale:Z
    or-int/2addr v0, v1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->animateScale:Z
  .line 117
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->animateHeight:Z
    iget-boolean v1, p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->animateHeight:Z
    or-int/2addr v0, v1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->animateHeight:Z
  .line 118
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->animateTopInset:Z
    iget-boolean v1, p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->animateTopInset:Z
    or-int/2addr v0, v1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->animateTopInset:Z
  .line 119
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->animateDimmed:Z
    iget-boolean v1, p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->animateDimmed:Z
    or-int/2addr v0, v1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->animateDimmed:Z
  .line 120
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->animateDark:Z
    iget-boolean v1, p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->animateDark:Z
    or-int/2addr v0, v1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->animateDark:Z
  .line 121
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->animateHideSensitive:Z
    iget-boolean v1, p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->animateHideSensitive:Z
    or-int/2addr v0, v1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->animateHideSensitive:Z
  .line 122
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->hasDelays:Z
    iget-boolean v1, p1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->hasDelays:Z
    or-int/2addr v0, v1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->hasDelays:Z
  .line 123
    return-void
.end method

.method private reset()V
  .registers 2
  .prologue
    const/4 v0, 0
  .line 126
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->animateAlpha:Z
  .line 127
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->animateY:Z
  .line 128
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->animateZ:Z
  .line 129
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->animateScale:Z
  .line 130
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->animateHeight:Z
  .line 131
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->animateTopInset:Z
  .line 132
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->animateDimmed:Z
  .line 133
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->animateDark:Z
  .line 134
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->animateHideSensitive:Z
  .line 135
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->hasDelays:Z
  .line 136
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->hasGoToFullShadeEvent:Z
  .line 137
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->hasDarkEvent:Z
  .line 138
    const/4 v0, -1
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->darkAnimationOriginIndex:I
  .line 140
    return-void
.end method

.method public animateAlpha()Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;
  .registers 2
  .prologue
  .line 40
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->animateAlpha:Z
  .line 41
    return-object p0
.end method

.method public animateDark()Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;
  .registers 2
  .prologue
  .line 80
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->animateDark:Z
  .line 81
    return-object p0
.end method

.method public animateDimmed()Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;
  .registers 2
  .prologue
  .line 75
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->animateDimmed:Z
  .line 76
    return-object p0
.end method

.method public animateHeight()Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;
  .registers 2
  .prologue
  .line 65
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->animateHeight:Z
  .line 66
    return-object p0
.end method

.method public animateHideSensitive()Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;
  .registers 2
  .prologue
  .line 85
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->animateHideSensitive:Z
  .line 86
    return-object p0
.end method

.method public animateScale()Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;
  .registers 2
  .prologue
  .line 60
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->animateScale:Z
  .line 61
    return-object p0
.end method

.method public animateTopInset()Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;
  .registers 2
  .prologue
  .line 70
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->animateTopInset:Z
  .line 71
    return-object p0
.end method

.method public animateY()Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;
  .registers 2
  .prologue
  .line 45
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->animateY:Z
  .line 46
    return-object p0
.end method

.method public animateZ()Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;
  .registers 2
  .prologue
  .line 55
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->animateZ:Z
  .line 56
    return-object p0
.end method

.method public applyCombination(Ljava/util/ArrayList;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/ArrayList",
      "<",
      "Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout$AnimationEvent;",
      ">;)V"
    }
  .end annotation
  .registers 8
  .prologue
    const/4 v5, 1
  .line 95
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->reset()V
  .line 96
    invoke-virtual { p1 }, Ljava/util/ArrayList;->size()I
    move-result v3
  .line 97
    const/4 v0, 0
    move v2, v0
  :L0
    if-ge v2, v3, :L3
  .line 98
    invoke-virtual { p1, v2 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout$AnimationEvent;
  .line 99
    invoke-virtual { p1, v2 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout$AnimationEvent;
    iget-object v1, v1, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout$AnimationEvent;->filter:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;
    invoke-direct { p0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->combineFilter(Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;)V
  .line 100
    iget v1, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout$AnimationEvent;->animationType:I
    const/16 v4, 10
    if-ne v1, v4, :L1
  .line 102
    iput-boolean v5, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->hasGoToFullShadeEvent:Z
  :L1
  .line 104
    iget v1, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout$AnimationEvent;->animationType:I
    const/16 v4, 9
    if-ne v1, v4, :L2
  .line 106
    iput-boolean v5, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->hasDarkEvent:Z
  .line 107
    iget v0, v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/NotificationStackScrollLayout$AnimationEvent;->darkAnimationOriginIndex:I
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->darkAnimationOriginIndex:I
  :L2
  .line 97
    add-int/lit8 v0, v2, 1
    move v2, v0
    goto :L0
  :L3
  .line 110
    return-void
.end method

.method public hasDelays()Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;
  .registers 2
  .prologue
  .line 50
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/AnimationFilter;->hasDelays:Z
  .line 51
    return-object p0
.end method
