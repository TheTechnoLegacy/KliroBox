.class public Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$AnimationBundle;
.super Ljava/util/ArrayList;
.source "GlowPad44.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;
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

.field final synthetic this$0:Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;

.method private constructor <init>(Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;)V
  .registers 2
  .prologue
  .line 124
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$AnimationBundle;->this$0:Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;
    invoke-direct { p0 }, Ljava/util/ArrayList;-><init>()V
    return-void
.end method

.method synthetic constructor <init>(Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$1;)V
  .registers 3
  .prologue
  .line 124
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$AnimationBundle;-><init>(Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44;)V
    return-void
.end method

.method public cancel()V
  .registers 4
  .prologue
  .line 138
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$AnimationBundle;->size()I
    move-result v2
  .line 139
    const/4 v0, 0
    move v1, v0
  :L0
    if-ge v1, v2, :L1
  .line 140
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$AnimationBundle;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/common/glowpad/Tweener;
  .line 141
    iget-object v0, v0, Lcom/techno/technoui/themes/common/glowpad/Tweener;->animator:Landroid/animation/ObjectAnimator;
    invoke-virtual { v0 }, Landroid/animation/ObjectAnimator;->cancel()V
  .line 139
    add-int/lit8 v0, v1, 1
    move v1, v0
    goto :L0
  :L1
  .line 143
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$AnimationBundle;->clear()V
  .line 144
    return-void
.end method

.method public setSuspended(Z)V
  .registers 2
  .prologue
  .line 156
    iput-boolean p1, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$AnimationBundle;->mSuspended:Z
  .line 157
    return-void
.end method

.method public start()V
  .registers 4
  .prologue
  .line 129
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$AnimationBundle;->mSuspended:Z
    if-eqz v0, :L1
  :L0
  .line 135
    return-void
  :L1
  .line 130
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$AnimationBundle;->size()I
    move-result v2
  .line 131
    const/4 v0, 0
    move v1, v0
  :L2
    if-ge v1, v2, :L0
  .line 132
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$AnimationBundle;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/common/glowpad/Tweener;
  .line 133
    iget-object v0, v0, Lcom/techno/technoui/themes/common/glowpad/Tweener;->animator:Landroid/animation/ObjectAnimator;
    invoke-virtual { v0 }, Landroid/animation/ObjectAnimator;->start()V
  .line 131
    add-int/lit8 v0, v1, 1
    move v1, v0
    goto :L2
.end method

.method public stop()V
  .registers 4
  .prologue
  .line 147
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$AnimationBundle;->size()I
    move-result v2
  .line 148
    const/4 v0, 0
    move v1, v0
  :L0
    if-ge v1, v2, :L1
  .line 149
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$AnimationBundle;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/common/glowpad/Tweener;
  .line 150
    iget-object v0, v0, Lcom/techno/technoui/themes/common/glowpad/Tweener;->animator:Landroid/animation/ObjectAnimator;
    invoke-virtual { v0 }, Landroid/animation/ObjectAnimator;->end()V
  .line 148
    add-int/lit8 v0, v1, 1
    move v1, v0
    goto :L0
  :L1
  .line 152
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/glowpad/GlowPad44$AnimationBundle;->clear()V
  .line 153
    return-void
.end method
