.class public Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems;
.super Landroid/widget/FrameLayout;
.source "QSDetailItems.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems$H;,
    Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems$Callback;,
    Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems$Item;
  }
.end annotation

.field private final static DEBUG:Z = false

.field private final static TAG:Ljava/lang/String; = "QSDetailItems"

.field private mCallback:Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems$Callback;

.field private final mContext:Landroid/content/Context;

.field private mEmpty:Landroid/view/View;

.field private mEmptyIcon:Landroid/widget/ImageView;

.field private mEmptyText:Landroid/widget/TextView;

.field private final mHandler:Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems$H;

.field private mItems:Landroid/widget/LinearLayout;

.field private mItemsVisible:Z

.field private mMaxItems:I

.field private mMinHeightSpacer:Landroid/view/View;

.field private mTag:Ljava/lang/String;

.method static constructor <clinit>()V
  .registers 2
  .prologue
  .line 44
    const-string v0, "QSDetailItems"
    const/4 v1, 3
    invoke-static { v0, v1 }, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z
    move-result v0
    sput-boolean v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems;->DEBUG:Z
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 4
  .prologue
  .line 60
    invoke-direct { p0, p1, p2 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 47
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems$H;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems$H;-><init>(Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems;->mHandler:Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems$H;
  .line 51
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems;->mItemsVisible:Z
  .line 61
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems;->mContext:Landroid/content/Context;
  .line 62
    const-string v0, "QSDetailItems"
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems;->mTag:Ljava/lang/String;
  .line 63
    return-void
.end method

.method static synthetic access$000(Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems;)Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems$Callback;
  .registers 2
  .prologue
  .line 42
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems;->mCallback:Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems$Callback;
    return-object v0
.end method

.method static synthetic access$100(Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems;[Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems$Item;)V
  .registers 2
  .prologue
  .line 42
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems;->handleSetItems([Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems$Item;)V
    return-void
.end method

.method static synthetic access$200(Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems;Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems$Callback;)V
  .registers 2
  .prologue
  .line 42
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems;->handleSetCallback(Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems$Callback;)V
    return-void
.end method

.method static synthetic access$300(Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems;Z)V
  .registers 2
  .prologue
  .line 42
    invoke-direct { p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems;->handleSetItemsVisible(Z)V
    return-void
.end method

.method private bind(Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems$Item;Landroid/view/View;)V
  .registers 10
  .prologue
    const/16 v4, 8
    const/4 v3, 1
    const/4 v2, 0
  .line 176
    if-nez p2, :L0
  .line 177
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems;->mContext:Landroid/content/Context;
    invoke-static { v0 }, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;
    move-result-object v0
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$layout;->qs_detail_item:I
    invoke-virtual { v0, v1, p0, v2 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object p2
  .line 178
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems;->mItems:Landroid/widget/LinearLayout;
    invoke-virtual { v0, p2 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  :L0
  .line 180
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems;->mItemsVisible:Z
    if-eqz v0, :L9
    move v0, v2
  :L1
    invoke-virtual { p2, v0 }, Landroid/view/View;->setVisibility(I)V
  .line 181
    const v0, 16908294
    invoke-virtual { p2, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/ImageView;
  .line 182
    iget v1, p1, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems$Item;->icon:I
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setImageResource(I)V
  .line 183
    invoke-virtual { v0 }, Landroid/widget/ImageView;->getOverlay()Landroid/view/ViewOverlay;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/view/ViewOverlay;->clear()V
  .line 184
    iget-object v1, p1, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems$Item;->overlay:Landroid/graphics/drawable/Drawable;
    if-eqz v1, :L2
  .line 185
    iget-object v1, p1, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems$Item;->overlay:Landroid/graphics/drawable/Drawable;
    iget-object v5, p1, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems$Item;->overlay:Landroid/graphics/drawable/Drawable;
    invoke-virtual { v5 }, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I
    move-result v5
    iget-object v6, p1, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems$Item;->overlay:Landroid/graphics/drawable/Drawable;
  .line 186
    invoke-virtual { v6 }, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I
    move-result v6
  .line 185
    invoke-virtual { v1, v2, v2, v5, v6 }, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V
  .line 187
    invoke-virtual { v0 }, Landroid/widget/ImageView;->getOverlay()Landroid/view/ViewOverlay;
    move-result-object v0
    iget-object v1, p1, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems$Item;->overlay:Landroid/graphics/drawable/Drawable;
    invoke-virtual { v0, v1 }, Landroid/view/ViewOverlay;->add(Landroid/graphics/drawable/Drawable;)V
  :L2
  .line 189
    const v0, 16908310
    invoke-virtual { p2, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
  .line 190
    iget-object v1, p1, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems$Item;->line1:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 191
    const v1, 16908304
    invoke-virtual { p2, v1 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v1
    check-cast v1, Landroid/widget/TextView;
  .line 192
    iget-object v5, p1, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems$Item;->line2:Ljava/lang/String;
    invoke-static { v5 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v5
    if-nez v5, :L10
    move v5, v3
  :L3
  .line 193
    if-eqz v5, :L11
  :L4
    invoke-virtual { v0, v3 }, Landroid/widget/TextView;->setMaxLines(I)V
  .line 194
    if-eqz v5, :L12
    move v0, v2
  :L5
    invoke-virtual { v1, v0 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 195
    if-eqz v5, :L13
    iget-object v0, p1, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems$Item;->line2:Ljava/lang/String;
  :L6
    invoke-virtual { v1, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 196
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems;->mContext:Landroid/content/Context;
    invoke-virtual { v0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v1
  .line 197
    if-eqz v5, :L14
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$dimen;->qs_detail_item_height_twoline:I
  :L7
  .line 196
    invoke-virtual { v1, v0 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v0
    invoke-virtual { p2, v0 }, Landroid/view/View;->setMinimumHeight(I)V
  .line 198
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems$1;
    invoke-direct { v0, p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems$1;-><init>(Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems;Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems$Item;)V
    invoke-virtual { p2, v0 }, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 206
    const v0, 16908296
    invoke-virtual { p2, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/ImageView;
  .line 207
    iget-boolean v1, p1, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems$Item;->canDisconnect:Z
    if-eqz v1, :L15
  :L8
    invoke-virtual { v0, v2 }, Landroid/widget/ImageView;->setVisibility(I)V
  .line 208
    new-instance v1, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems$2;
    invoke-direct { v1, p0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems$2;-><init>(Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems;Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems$Item;)V
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 216
    return-void
  :L9
  .line 180
    const/4 v0, 4
    goto/16 :L1
  :L10
    move v5, v2
  .line 192
    goto :L3
  :L11
  .line 193
    const/4 v3, 2
    goto :L4
  :L12
    move v0, v4
  .line 194
    goto :L5
  :L13
  .line 195
    const/4 v0, 0
    goto :L6
  :L14
  .line 197
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$dimen;->qs_detail_item_height:I
    goto :L7
  :L15
    move v2, v4
  .line 207
    goto :L8
.end method

.method public static convertOrInflate(Landroid/content/Context;Landroid/view/View;Landroid/view/ViewGroup;)Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems;
  .registers 6
  .prologue
  .line 66
    instance-of v0, p1, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems;
    if-eqz v0, :L1
  .line 67
    check-cast p1, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems;
  :L0
  .line 69
    return-object p1
  :L1
    invoke-static { p0 }, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;
    move-result-object v0
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$layout;->qs_detail_items:I
    const/4 v2, 0
    invoke-virtual { v0, v1, p2, v2 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems;
    move-object p1, v0
    goto :L0
.end method

.method private handleSetCallback(Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems$Callback;)V
  .registers 2
  .prologue
  .line 152
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems;->mCallback:Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems$Callback;
  .line 153
    return-void
.end method

.method private handleSetItems([Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems$Item;)V
  .registers 7
  .prologue
    const/16 v3, 8
    const/4 v1, 0
  .line 156
    if-eqz p1, :L4
    array-length v0, p1
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems;->mMaxItems:I
    invoke-static { v0, v2 }, Ljava/lang/Math;->min(II)I
    move-result v0
  :L0
  .line 157
    iget-object v4, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems;->mEmpty:Landroid/view/View;
    if-nez v0, :L5
    move v2, v1
  :L1
    invoke-virtual { v4, v2 }, Landroid/view/View;->setVisibility(I)V
  .line 158
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems;->mItems:Landroid/widget/LinearLayout;
    if-nez v0, :L6
  :L2
    invoke-virtual { v2, v3 }, Landroid/widget/LinearLayout;->setVisibility(I)V
  .line 159
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems;->mItems:Landroid/widget/LinearLayout;
    invoke-virtual { v2 }, Landroid/widget/LinearLayout;->getChildCount()I
    move-result v2
    add-int/lit8 v2, v2, -1
  :L3
    if-lt v2, v0, :L7
  .line 160
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems;->mItems:Landroid/widget/LinearLayout;
    invoke-virtual { v3, v2 }, Landroid/widget/LinearLayout;->removeViewAt(I)V
  .line 159
    add-int/lit8 v2, v2, -1
    goto :L3
  :L4
    move v0, v1
  .line 156
    goto :L0
  :L5
    move v2, v3
  .line 157
    goto :L1
  :L6
    move v3, v1
  .line 158
    goto :L2
  :L7
  .line 162
    if-ge v1, v0, :L8
  .line 163
    aget-object v2, p1, v1
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems;->mItems:Landroid/widget/LinearLayout;
    invoke-virtual { v3, v1 }, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;
    move-result-object v3
    invoke-direct { p0, v2, v3 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems;->bind(Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems$Item;Landroid/view/View;)V
  .line 162
    add-int/lit8 v1, v1, 1
    goto :L7
  :L8
  .line 165
    return-void
.end method

.method private handleSetItemsVisible(Z)V
  .registers 6
  .prologue
    const/4 v1, 0
  .line 168
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems;->mItemsVisible:Z
    if-ne v0, p1, :L1
  :L0
  .line 173
    return-void
  :L1
  .line 169
    iput-boolean p1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems;->mItemsVisible:Z
    move v0, v1
  :L2
  .line 170
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems;->mItems:Landroid/widget/LinearLayout;
    invoke-virtual { v2 }, Landroid/widget/LinearLayout;->getChildCount()I
    move-result v2
    if-ge v0, v2, :L0
  .line 171
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems;->mItems:Landroid/widget/LinearLayout;
    invoke-virtual { v2, v0 }, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;
    move-result-object v3
    iget-boolean v2, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems;->mItemsVisible:Z
    if-eqz v2, :L4
    move v2, v1
  :L3
    invoke-virtual { v3, v2 }, Landroid/view/View;->setVisibility(I)V
  .line 170
    add-int/lit8 v0, v0, 1
    goto :L2
  :L4
  .line 171
    const/4 v2, 4
    goto :L3
.end method

.method protected onAttachedToWindow()V
  .registers 3
  .prologue
  .line 125
    invoke-super { p0 }, Landroid/widget/FrameLayout;->onAttachedToWindow()V
  .line 126
    sget-boolean v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems;->DEBUG:Z
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems;->mTag:Ljava/lang/String;
    const-string v1, "onAttachedToWindow"
    invoke-static { v0, v1 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  :L0
  .line 127
    return-void
.end method

.method protected onConfigurationChanged(Landroid/content/res/Configuration;)V
  .registers 7
  .prologue
  .line 92
    invoke-super { p0, p1 }, Landroid/widget/FrameLayout;->onConfigurationChanged(Landroid/content/res/Configuration;)V
  .line 93
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems;->mEmptyText:Landroid/widget/TextView;
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$dimen;->qs_detail_empty_text_size:I
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/FontSizeUtils;->updateFontSize(Landroid/widget/TextView;I)V
  .line 94
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems;->mItems:Landroid/widget/LinearLayout;
    invoke-virtual { v0 }, Landroid/widget/LinearLayout;->getChildCount()I
    move-result v1
  .line 95
    const/4 v0, 0
  :L0
    if-ge v0, v1, :L1
  .line 96
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems;->mItems:Landroid/widget/LinearLayout;
    invoke-virtual { v2, v0 }, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;
    move-result-object v2
  .line 97
    const v3, 16908310
    sget v4, Lcom/techno/technoui/themes/lollipop/panel/R$dimen;->qs_detail_item_primary_text_size:I
    invoke-static { v2, v3, v4 }, Lcom/techno/technoui/themes/lollipop/panel/FontSizeUtils;->updateFontSize(Landroid/view/View;II)V
  .line 99
    const v3, 16908304
    sget v4, Lcom/techno/technoui/themes/lollipop/panel/R$dimen;->qs_detail_item_secondary_text_size:I
    invoke-static { v2, v3, v4 }, Lcom/techno/technoui/themes/lollipop/panel/FontSizeUtils;->updateFontSize(Landroid/view/View;II)V
  .line 95
    add-int/lit8 v0, v0, 1
    goto :L0
  :L1
  .line 102
    return-void
.end method

.method protected onDetachedFromWindow()V
  .registers 3
  .prologue
  .line 131
    invoke-super { p0 }, Landroid/widget/FrameLayout;->onDetachedFromWindow()V
  .line 132
    sget-boolean v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems;->DEBUG:Z
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems;->mTag:Ljava/lang/String;
    const-string v1, "onDetachedFromWindow"
    invoke-static { v0, v1 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  :L0
  .line 133
    const/4 v0, 0
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems;->mCallback:Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems$Callback;
  .line 134
    return-void
.end method

.method protected onFinishInflate()V
  .registers 3
  .prologue
    const/16 v1, 8
  .line 75
    invoke-super { p0 }, Landroid/widget/FrameLayout;->onFinishInflate()V
  .line 76
    const v0, 16908298
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/LinearLayout;
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems;->mItems:Landroid/widget/LinearLayout;
  .line 77
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems;->mItems:Landroid/widget/LinearLayout;
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->setVisibility(I)V
  .line 78
    const v0, 16908292
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems;->findViewById(I)Landroid/view/View;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems;->mEmpty:Landroid/view/View;
  .line 79
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems;->mEmpty:Landroid/view/View;
    invoke-virtual { v0, v1 }, Landroid/view/View;->setVisibility(I)V
  .line 80
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems;->mEmpty:Landroid/view/View;
    const v1, 16908310
    invoke-virtual { v0, v1 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems;->mEmptyText:Landroid/widget/TextView;
  .line 81
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems;->mEmpty:Landroid/view/View;
    const v1, 16908294
    invoke-virtual { v0, v1 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/ImageView;
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems;->mEmptyIcon:Landroid/widget/ImageView;
  .line 82
    sget v0, Lcom/techno/technoui/themes/lollipop/panel/R$id;->min_height_spacer:I
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems;->findViewById(I)Landroid/view/View;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems;->mMinHeightSpacer:Landroid/view/View;
  .line 85
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$integer;->quick_settings_detail_max_item_count:I
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getInteger(I)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems;->mMaxItems:I
  .line 87
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems;->mMaxItems:I
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems;->setMinHeightInItems(I)V
  .line 88
    return-void
.end method

.method public setCallback(Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems$Callback;)V
  .registers 4
  .prologue
    const/4 v1, 2
  .line 137
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems;->mHandler:Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems$H;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems$H;->removeMessages(I)V
  .line 138
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems;->mHandler:Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems$H;
    invoke-virtual { v0, v1, p1 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems$H;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/os/Message;->sendToTarget()V
  .line 139
    return-void
.end method

.method public setEmptyState(II)V
  .registers 4
  .prologue
  .line 109
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems;->mEmptyIcon:Landroid/widget/ImageView;
    invoke-virtual { v0, p1 }, Landroid/widget/ImageView;->setImageResource(I)V
  .line 110
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems;->mEmptyText:Landroid/widget/TextView;
    invoke-virtual { v0, p2 }, Landroid/widget/TextView;->setText(I)V
  .line 111
    return-void
.end method

.method public setItems([Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems$Item;)V
  .registers 4
  .prologue
    const/4 v1, 1
  .line 142
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems;->mHandler:Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems$H;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems$H;->removeMessages(I)V
  .line 143
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems;->mHandler:Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems$H;
    invoke-virtual { v0, v1, p1 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems$H;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/os/Message;->sendToTarget()V
  .line 144
    return-void
.end method

.method public setItemsVisible(Z)V
  .registers 6
  .prologue
    const/4 v3, 3
    const/4 v1, 0
  .line 147
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems;->mHandler:Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems$H;
    invoke-virtual { v0, v3 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems$H;->removeMessages(I)V
  .line 148
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems;->mHandler:Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems$H;
    if-eqz p1, :L1
    const/4 v0, 1
  :L0
    invoke-virtual { v2, v3, v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems$H;->obtainMessage(III)Landroid/os/Message;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/os/Message;->sendToTarget()V
  .line 149
    return-void
  :L1
    move v0, v1
  .line 148
    goto :L0
.end method

.method public setMinHeightInItems(I)V
  .registers 5
  .prologue
  .line 117
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems;->mMinHeightSpacer:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
  .line 118
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    sget v2, Lcom/techno/technoui/themes/lollipop/panel/R$dimen;->qs_detail_item_height:I
    invoke-virtual { v1, v2 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v1
    mul-int/2addr v1, p1
    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I
  .line 120
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems;->mMinHeightSpacer:Landroid/view/View;
    invoke-virtual { v1, v0 }, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  .line 121
    return-void
.end method

.method public setTagSuffix(Ljava/lang/String;)V
  .registers 4
  .prologue
  .line 105
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v1, "QSDetailItems."
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDetailItems;->mTag:Ljava/lang/String;
  .line 106
    return-void
.end method
