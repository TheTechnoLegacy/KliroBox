.class public abstract Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableOutlineView;
.super Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;
.source "ExpandableOutlineView.java"

.field private mCustomOutline:Z

.field private final mOutlineRect:Landroid/graphics/Rect;

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 4
  .prologue
  .line 36
    invoke-direct { p0, p1, p2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 32
    new-instance v0, Landroid/graphics/Rect;
    invoke-direct { v0 }, Landroid/graphics/Rect;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableOutlineView;->mOutlineRect:Landroid/graphics/Rect;
  .line 37
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableOutlineView$1;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableOutlineView$1;-><init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableOutlineView;)V
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableOutlineView;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V
  .line 50
    return-void
.end method

.method static synthetic access$000(Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableOutlineView;)Z
  .registers 2
  .prologue
  .line 30
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableOutlineView;->mCustomOutline:Z
    return v0
.end method

.method static synthetic access$100(Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableOutlineView;)Landroid/graphics/Rect;
  .registers 2
  .prologue
  .line 30
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableOutlineView;->mOutlineRect:Landroid/graphics/Rect;
    return-object v0
.end method

.method public setActualHeight(IZ)V
  .registers 3
  .prologue
  .line 54
    invoke-super { p0, p1, p2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->setActualHeight(IZ)V
  .line 55
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableOutlineView;->invalidateOutline()V
  .line 56
    return-void
.end method

.method public setClipTopAmount(I)V
  .registers 2
  .prologue
  .line 60
    invoke-super { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->setClipTopAmount(I)V
  .line 61
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableOutlineView;->invalidateOutline()V
  .line 62
    return-void
.end method

.method protected setOutlineRect(FFFF)V
  .registers 10
  .prologue
  .line 74
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableOutlineView;->mCustomOutline:Z
  .line 76
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableOutlineView;->mOutlineRect:Landroid/graphics/Rect;
    float-to-int v1, p1
    float-to-int v2, p2
    float-to-int v3, p3
    float-to-int v4, p4
    invoke-virtual { v0, v1, v2, v3, v4 }, Landroid/graphics/Rect;->set(IIII)V
  .line 79
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableOutlineView;->mOutlineRect:Landroid/graphics/Rect;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableOutlineView;->mOutlineRect:Landroid/graphics/Rect;
    iget v1, v1, Landroid/graphics/Rect;->bottom:I
    int-to-float v1, v1
    invoke-static { p2, v1 }, Ljava/lang/Math;->max(FF)F
    move-result v1
    float-to-int v1, v1
    iput v1, v0, Landroid/graphics/Rect;->bottom:I
  .line 80
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableOutlineView;->mOutlineRect:Landroid/graphics/Rect;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableOutlineView;->mOutlineRect:Landroid/graphics/Rect;
    iget v1, v1, Landroid/graphics/Rect;->right:I
    int-to-float v1, v1
    invoke-static { p1, v1 }, Ljava/lang/Math;->max(FF)F
    move-result v1
    float-to-int v1, v1
    iput v1, v0, Landroid/graphics/Rect;->right:I
  .line 82
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableOutlineView;->invalidateOutline()V
  .line 83
    return-void
.end method

.method protected setOutlineRect(Landroid/graphics/RectF;)V
  .registers 6
  .prologue
  .line 65
    if-eqz p1, :L1
  .line 66
    iget v0, p1, Landroid/graphics/RectF;->left:F
    iget v1, p1, Landroid/graphics/RectF;->top:F
    iget v2, p1, Landroid/graphics/RectF;->right:F
    iget v3, p1, Landroid/graphics/RectF;->bottom:F
    invoke-virtual { p0, v0, v1, v2, v3 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableOutlineView;->setOutlineRect(FFFF)V
  :L0
  .line 71
    return-void
  :L1
  .line 68
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableOutlineView;->mCustomOutline:Z
  .line 69
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableOutlineView;->invalidateOutline()V
    goto :L0
.end method
