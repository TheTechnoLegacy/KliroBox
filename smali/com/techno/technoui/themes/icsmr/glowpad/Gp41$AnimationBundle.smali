.class public Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$AnimationBundle;
.super Ljava/util/ArrayList;
.source "Gp41.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 2
  name = "AnimationBundle"
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/util/ArrayList",
    "<",
    "Lcom/techno/technoui/themes/common/glowpad/Tweener;",
    ">;"
  }
.end annotation

.field private final static serialVersionUID:J = -6319262269245852568L

.field private mSuspended:Z

.field final synthetic this$0:Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;

.method private constructor <init>(Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;)V
  .registers 2
  .prologue
  .line 120
    iput-object p1, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$AnimationBundle;->this$0:Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;
    invoke-direct { p0 }, Ljava/util/ArrayList;-><init>()V
    return-void
.end method

.method synthetic constructor <init>(Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$1;)V
  .registers 3
  .prologue
  .line 120
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$AnimationBundle;-><init>(Lcom/techno/technoui/themes/icsmr/glowpad/Gp41;)V
    return-void
.end method

.method public cancel()V
  .registers 4
  .prologue
  .line 134
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$AnimationBundle;->size()I
    move-result v2
  .line 135
    const/4 v0, 0
    move v1, v0
  :L0
    if-ge v1, v2, :L1
  .line 136
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$AnimationBundle;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/common/glowpad/Tweener;
  .line 137
    iget-object v0, v0, Lcom/techno/technoui/themes/common/glowpad/Tweener;->animator:Landroid/animation/ObjectAnimator;
    invoke-virtual { v0 }, Landroid/animation/ObjectAnimator;->cancel()V
  .line 135
    add-int/lit8 v0, v1, 1
    move v1, v0
    goto :L0
  :L1
  .line 139
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$AnimationBundle;->clear()V
  .line 140
    return-void
.end method

.method public setSuspended(Z)V
  .registers 2
  .prologue
  .line 152
    iput-boolean p1, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$AnimationBundle;->mSuspended:Z
  .line 153
    return-void
.end method

.method public start()V
  .registers 4
  .prologue
  .line 125
    iget-boolean v0, p0, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$AnimationBundle;->mSuspended:Z
    if-eqz v0, :L1
  :L0
  .line 131
    return-void
  :L1
  .line 126
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$AnimationBundle;->size()I
    move-result v2
  .line 127
    const/4 v0, 0
    move v1, v0
  :L2
    if-ge v1, v2, :L0
  .line 128
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$AnimationBundle;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/common/glowpad/Tweener;
  .line 129
    iget-object v0, v0, Lcom/techno/technoui/themes/common/glowpad/Tweener;->animator:Landroid/animation/ObjectAnimator;
    invoke-virtual { v0 }, Landroid/animation/ObjectAnimator;->start()V
  .line 127
    add-int/lit8 v0, v1, 1
    move v1, v0
    goto :L2
.end method

.method public stop()V
  .registers 4
  .prologue
  .line 143
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$AnimationBundle;->size()I
    move-result v2
  .line 144
    const/4 v0, 0
    move v1, v0
  :L0
    if-ge v1, v2, :L1
  .line 145
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$AnimationBundle;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/common/glowpad/Tweener;
  .line 146
    iget-object v0, v0, Lcom/techno/technoui/themes/common/glowpad/Tweener;->animator:Landroid/animation/ObjectAnimator;
    invoke-virtual { v0 }, Landroid/animation/ObjectAnimator;->end()V
  .line 144
    add-int/lit8 v0, v1, 1
    move v1, v0
    goto :L0
  :L1
  .line 148
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icsmr/glowpad/Gp41$AnimationBundle;->clear()V
  .line 149
    return-void
.end method
