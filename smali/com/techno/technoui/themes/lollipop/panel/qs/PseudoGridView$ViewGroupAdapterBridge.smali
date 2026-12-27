.class public Lcom/techno/technoui/themes/lollipop/panel/qs/PseudoGridView$ViewGroupAdapterBridge;
.super Landroid/database/DataSetObserver;
.source "PseudoGridView.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/lollipop/panel/qs/PseudoGridView;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 9
  name = "ViewGroupAdapterBridge"
.end annotation

.field private final mAdapter:Landroid/widget/BaseAdapter;

.field private mReleased:Z

.field private final mViewGroup:Ljava/lang/ref/WeakReference;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/lang/ref/WeakReference",
      "<",
      "Landroid/view/ViewGroup;",
      ">;"
    }
  .end annotation
.end field

.method private constructor <init>(Landroid/view/ViewGroup;Landroid/widget/BaseAdapter;)V
  .registers 4
  .prologue
  .line 138
    invoke-direct { p0 }, Landroid/database/DataSetObserver;-><init>()V
  .line 139
    new-instance v0, Ljava/lang/ref/WeakReference;
    invoke-direct { v0, p1 }, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/PseudoGridView$ViewGroupAdapterBridge;->mViewGroup:Ljava/lang/ref/WeakReference;
  .line 140
    iput-object p2, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/PseudoGridView$ViewGroupAdapterBridge;->mAdapter:Landroid/widget/BaseAdapter;
  .line 141
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/PseudoGridView$ViewGroupAdapterBridge;->mReleased:Z
  .line 142
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/PseudoGridView$ViewGroupAdapterBridge;->mAdapter:Landroid/widget/BaseAdapter;
    invoke-virtual { v0, p0 }, Landroid/widget/BaseAdapter;->registerDataSetObserver(Landroid/database/DataSetObserver;)V
  .line 143
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/PseudoGridView$ViewGroupAdapterBridge;->refresh()V
  .line 144
    return-void
.end method

.method public static link(Landroid/view/ViewGroup;Landroid/widget/BaseAdapter;)V
  .registers 3
  .prologue
  .line 135
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/qs/PseudoGridView$ViewGroupAdapterBridge;
    invoke-direct { v0, p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/qs/PseudoGridView$ViewGroupAdapterBridge;-><init>(Landroid/view/ViewGroup;Landroid/widget/BaseAdapter;)V
  .line 136
    return-void
.end method

.method private refresh()V
  .registers 8
  .prologue
  .line 147
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/PseudoGridView$ViewGroupAdapterBridge;->mReleased:Z
    if-eqz v0, :L1
  :L0
  .line 178
    return-void
  :L1
  .line 150
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/PseudoGridView$ViewGroupAdapterBridge;->mViewGroup:Ljava/lang/ref/WeakReference;
    invoke-virtual { v0 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/view/ViewGroup;
  .line 151
    if-nez v0, :L2
  .line 152
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/PseudoGridView$ViewGroupAdapterBridge;->release()V
    goto :L0
  :L2
  .line 155
    invoke-virtual { v0 }, Landroid/view/ViewGroup;->getChildCount()I
    move-result v3
  .line 156
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/PseudoGridView$ViewGroupAdapterBridge;->mAdapter:Landroid/widget/BaseAdapter;
    invoke-virtual { v1 }, Landroid/widget/BaseAdapter;->getCount()I
    move-result v4
  .line 157
    invoke-static { v3, v4 }, Ljava/lang/Math;->max(II)I
    move-result v5
  .line 158
    const/4 v1, 0
    move v2, v1
  :L3
    if-ge v2, v5, :L0
  .line 159
    if-ge v2, v4, :L7
  .line 160
    const/4 v1, 0
  .line 161
    if-ge v2, v3, :L4
  .line 162
    invoke-virtual { v0, v2 }, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;
    move-result-object v1
  :L4
  .line 164
    iget-object v6, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/PseudoGridView$ViewGroupAdapterBridge;->mAdapter:Landroid/widget/BaseAdapter;
    invoke-virtual { v6, v2, v1, v0 }, Landroid/widget/BaseAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    move-result-object v6
  .line 165
    if-nez v1, :L6
  .line 167
    invoke-virtual { v0, v6 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V
  :L5
  .line 158
    add-int/lit8 v1, v2, 1
    move v2, v1
    goto :L3
  :L6
  .line 168
    if-eq v1, v6, :L5
  .line 170
    invoke-virtual { v0, v2 }, Landroid/view/ViewGroup;->removeViewAt(I)V
  .line 171
    invoke-virtual { v0, v6, v2 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;I)V
    goto :L5
  :L7
  .line 174
    invoke-virtual { v0 }, Landroid/view/ViewGroup;->getChildCount()I
    move-result v1
    add-int/lit8 v1, v1, -1
  .line 175
    invoke-virtual { v0, v1 }, Landroid/view/ViewGroup;->removeViewAt(I)V
    goto :L5
.end method

.method private release()V
  .registers 2
  .prologue
  .line 191
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/PseudoGridView$ViewGroupAdapterBridge;->mReleased:Z
    if-nez v0, :L0
  .line 192
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/PseudoGridView$ViewGroupAdapterBridge;->mReleased:Z
  .line 193
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/PseudoGridView$ViewGroupAdapterBridge;->mAdapter:Landroid/widget/BaseAdapter;
    invoke-virtual { v0, p0 }, Landroid/widget/BaseAdapter;->unregisterDataSetObserver(Landroid/database/DataSetObserver;)V
  :L0
  .line 195
    return-void
.end method

.method public onChanged()V
  .registers 1
  .prologue
  .line 182
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/PseudoGridView$ViewGroupAdapterBridge;->refresh()V
  .line 183
    return-void
.end method

.method public onInvalidated()V
  .registers 1
  .prologue
  .line 187
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/PseudoGridView$ViewGroupAdapterBridge;->release()V
  .line 188
    return-void
.end method
