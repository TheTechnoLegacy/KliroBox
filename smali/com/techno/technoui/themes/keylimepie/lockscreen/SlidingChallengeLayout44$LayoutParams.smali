.class public Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44$LayoutParams;
.super Landroid/view/ViewGroup$MarginLayoutParams;
.source "SlidingChallengeLayout44.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 9
  name = "LayoutParams"
.end annotation

.field public final static CHILD_TYPE_CHALLENGE:I = 2

.field public final static CHILD_TYPE_EXPAND_CHALLENGE_HANDLE:I = 6

.field public final static CHILD_TYPE_NONE:I = 0

.field public final static CHILD_TYPE_SCRIM:I = 4

.field public final static CHILD_TYPE_WIDGETS:I = 5

.field public childType:I

.field public maxHeight:I

.method public constructor <init>()V
  .registers 3
  .prologue
  .line 1210
    const/4 v0, -1
    const/4 v1, -2
    invoke-direct { p0, v0, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44$LayoutParams;-><init>(II)V
  .line 1211
    return-void
.end method

.method public constructor <init>(II)V
  .registers 4
  .prologue
  .line 1214
    invoke-direct { p0, p1, p2 }, Landroid/view/ViewGroup$MarginLayoutParams;-><init>(II)V
  .line 1200
    const/4 v0, 0
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44$LayoutParams;->childType:I
  .line 1215
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 8
  .prologue
    const/4 v4, 1
    const/4 v3, 0
  .line 1232
    invoke-direct { p0, p1, p2 }, Landroid/view/ViewGroup$MarginLayoutParams;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 1200
    iput v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44$LayoutParams;->childType:I
  .line 1234
    new-instance v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/K44$Attrs;
    const/4 v1, 2
    new-array v1, v1, [Ljava/lang/String;
    const-string v2, "layout_childType"
    aput-object v2, v1, v3
    const-string v2, "layout_maxHeight"
    aput-object v2, v1, v4
    invoke-direct { v0, p1, p2, v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/K44$Attrs;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;[Ljava/lang/String;)V
  .line 1235
    iget-object v1, v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/K44$Attrs;->a:Landroid/content/res/TypedArray;
  .line 1236
    iget-object v2, v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/K44$Attrs;->ix:[I
    aget v2, v2, v3
    invoke-virtual { v1, v2, v3 }, Landroid/content/res/TypedArray;->getInt(II)I
    move-result v2
    iput v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44$LayoutParams;->childType:I
  .line 1237
    iget-object v0, v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/K44$Attrs;->ix:[I
    aget v0, v0, v4
    invoke-virtual { v1, v0, v3 }, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44$LayoutParams;->maxHeight:I
  .line 1238
    invoke-virtual { v1 }, Landroid/content/res/TypedArray;->recycle()V
  .line 1239
    return-void
.end method

.method public constructor <init>(Landroid/view/ViewGroup$LayoutParams;)V
  .registers 3
  .prologue
  .line 1218
    invoke-direct { p0, p1 }, Landroid/view/ViewGroup$MarginLayoutParams;-><init>(Landroid/view/ViewGroup$LayoutParams;)V
  .line 1200
    const/4 v0, 0
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44$LayoutParams;->childType:I
  .line 1219
    return-void
.end method

.method public constructor <init>(Landroid/view/ViewGroup$MarginLayoutParams;)V
  .registers 3
  .prologue
  .line 1222
    invoke-direct { p0, p1 }, Landroid/view/ViewGroup$MarginLayoutParams;-><init>(Landroid/view/ViewGroup$MarginLayoutParams;)V
  .line 1200
    const/4 v0, 0
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44$LayoutParams;->childType:I
  .line 1223
    return-void
.end method

.method public constructor <init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44$LayoutParams;)V
  .registers 3
  .prologue
  .line 1226
    invoke-direct { p0, p1 }, Landroid/view/ViewGroup$MarginLayoutParams;-><init>(Landroid/view/ViewGroup$MarginLayoutParams;)V
  .line 1200
    const/4 v0, 0
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44$LayoutParams;->childType:I
  .line 1228
    iget v0, p1, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44$LayoutParams;->childType:I
    iput v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/SlidingChallengeLayout44$LayoutParams;->childType:I
  .line 1229
    return-void
.end method
