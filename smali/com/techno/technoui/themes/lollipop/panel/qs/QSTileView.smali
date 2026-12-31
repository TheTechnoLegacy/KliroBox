.class public Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;
.super Landroid/view/ViewGroup;
.source "QSTileView.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView$H;
  }
.end annotation

.field private final static CONDENSED:Landroid/graphics/Typeface;

.field private mClickPrimary:Landroid/view/View$OnClickListener;

.field private mClickSecondary:Landroid/view/View$OnClickListener;

.field protected final mContext:Landroid/content/Context;

.field private final mDivider:Landroid/view/View;

.field private mDual:Z

.field private mDualLabel:Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;

.field private final mDualTileVerticalPaddingPx:I

.field private final mHandler:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView$H;

.field private final mIcon:Landroid/view/View;

.field private final mIconSizePx:I

.field private mLabel:Landroid/widget/TextView;

.field private mLongClick:Landroid/view/View$OnLongClickListener;

.field private mRipple:Landroid/graphics/drawable/RippleDrawable;

.field private mTileBackground:Landroid/graphics/drawable/Drawable;

.field private final mTilePaddingBelowIconPx:I

.field private mTilePaddingTopPx:I

.field private final mTileSpacingPx:I

.field private final mTopBackgroundView:Landroid/view/View;

.method static constructor <clinit>()V
  .registers 2
  .prologue
  .line 47
    const-string v0, "sans-serif-condensed"
    const/4 v1, 0
    invoke-static { v0, v1 }, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;
    move-result-object v0
    sput-object v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->CONDENSED:Landroid/graphics/Typeface;
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
  .registers 6
  .prologue
  .line 71
    invoke-direct { p0, p1 }, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;)V
  .line 53
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView$H;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView$H;-><init>(Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mHandler:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView$H;
  .line 73
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mContext:Landroid/content/Context;
  .line 74
    invoke-virtual { p1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
  .line 75
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$dimen;->qs_tile_icon_size:I
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v1
    iput v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mIconSizePx:I
  .line 76
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$dimen;->qs_tile_spacing:I
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v1
    iput v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mTileSpacingPx:I
  .line 77
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$dimen;->qs_tile_padding_below_icon:I
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v1
    iput v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mTilePaddingBelowIconPx:I
  .line 78
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$dimen;->qs_dual_tile_padding_vertical:I
  .line 79
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v1
    iput v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mDualTileVerticalPaddingPx:I
  .line 80
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->newTileBackground()Landroid/graphics/drawable/Drawable;
    move-result-object v1
    iput-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mTileBackground:Landroid/graphics/drawable/Drawable;
  .line 81
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->recreateLabel()V
  .line 82
    const/4 v1, 0
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->setClipChildren(Z)V
  .line 84
    new-instance v1, Landroid/view/View;
    invoke-direct { v1, p1 }, Landroid/view/View;-><init>(Landroid/content/Context;)V
    iput-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mTopBackgroundView:Landroid/view/View;
  .line 85
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mTopBackgroundView:Landroid/view/View;
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->addView(Landroid/view/View;)V
  .line 87
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->createIcon()Landroid/view/View;
    move-result-object v1
    iput-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mIcon:Landroid/view/View;
  .line 88
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mIcon:Landroid/view/View;
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->addView(Landroid/view/View;)V
  .line 90
    new-instance v1, Landroid/view/View;
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mContext:Landroid/content/Context;
    invoke-direct { v1, v2 }, Landroid/view/View;-><init>(Landroid/content/Context;)V
    iput-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mDivider:Landroid/view/View;
  .line 91
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mDivider:Landroid/view/View;
    sget v2, Lcom/techno/technoui/themes/lollipop/panel/R$color;->qs_tile_divider:I
    invoke-virtual { v0, v2 }, Landroid/content/res/Resources;->getColor(I)I
    move-result v2
    invoke-virtual { v1, v2 }, Landroid/view/View;->setBackgroundColor(I)V
  .line 92
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$dimen;->qs_tile_divider_height:I
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v0
  .line 93
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mDivider:Landroid/view/View;
    new-instance v2, Landroid/view/ViewGroup$LayoutParams;
    const/4 v3, -1
    invoke-direct { v2, v3, v0 }, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V
    invoke-virtual { v1, v2 }, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  .line 94
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mDivider:Landroid/view/View;
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->addView(Landroid/view/View;)V
  .line 96
    const/4 v0, 1
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->setClickable(Z)V
  .line 98
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->updateTopPadding()V
  .line 99
    return-void
.end method

.method private static exactly(I)I
  .registers 2
  .prologue
  .line 255
    const/high16 v0, 0x40000000
    invoke-static { p0, v0 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v0
    return v0
.end method

.method private labelView()Landroid/view/View;
  .registers 2
  .prologue
  .line 235
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mDual:Z
    if-eqz v0, :L1
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mDualLabel:Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;
  :L0
    return-object v0
  :L1
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mLabel:Landroid/widget/TextView;
    goto :L0
.end method

.method private static layout(Landroid/view/View;II)V
  .registers 5
  .prologue
  .line 292
    invoke-virtual { p0 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v0
    add-int/2addr v0, p1
    invoke-virtual { p0 }, Landroid/view/View;->getMeasuredHeight()I
    move-result v1
    add-int/2addr v1, p2
    invoke-virtual { p0, p1, p2, v0, v1 }, Landroid/view/View;->layout(IIII)V
  .line 293
    return-void
.end method

.method private newTileBackground()Landroid/graphics/drawable/Drawable;
  .registers 4
  .prologue
    const/4 v2, 0
  .line 227
    const/4 v0, 1
    new-array v0, v0, [I
    const v1, 16843868
    aput v1, v0, v2
  .line 228
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mContext:Landroid/content/Context;
    invoke-virtual { v1, v0 }, Landroid/content/Context;->obtainStyledAttributes([I)Landroid/content/res/TypedArray;
    move-result-object v0
  .line 229
    invoke-virtual { v0, v2 }, Landroid/content/res/TypedArray;->getDrawable(I)Landroid/graphics/drawable/Drawable;
    move-result-object v1
  .line 230
    invoke-virtual { v0 }, Landroid/content/res/TypedArray;->recycle()V
  .line 231
    return-object v1
.end method

.method private recreateLabel()V
  .registers 9
  .prologue
    const v5, 16908310
    const/4 v7, 1
    const/4 v1, 0
    const/4 v6, 0
  .line 123
  .line 125
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mLabel:Landroid/widget/TextView;
    if-eqz v0, :L8
  .line 126
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mLabel:Landroid/widget/TextView;
    invoke-virtual { v0 }, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;
    move-result-object v0
  .line 127
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mLabel:Landroid/widget/TextView;
    invoke-virtual { p0, v2 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->removeView(Landroid/view/View;)V
  .line 128
    iput-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mLabel:Landroid/widget/TextView;
  :L0
  .line 130
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mDualLabel:Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;
    if-eqz v2, :L7
  .line 131
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mDualLabel:Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;->getText()Ljava/lang/String;
    move-result-object v2
  .line 132
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mLabel:Landroid/widget/TextView;
    invoke-virtual { v0 }, Landroid/widget/TextView;->getContentDescription()Ljava/lang/CharSequence;
    move-result-object v0
  .line 133
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mDualLabel:Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;
    invoke-virtual { p0, v3 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->removeView(Landroid/view/View;)V
  .line 134
    iput-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mDualLabel:Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;
    move-object v1, v0
  :L1
  .line 136
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mContext:Landroid/content/Context;
    invoke-virtual { v0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
  .line 137
    iget-boolean v3, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mDual:Z
    if-eqz v3, :L5
  .line 138
    new-instance v3, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;
    iget-object v4, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mContext:Landroid/content/Context;
    invoke-direct { v3, v4 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;-><init>(Landroid/content/Context;)V
    iput-object v3, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mDualLabel:Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;
  .line 139
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mDualLabel:Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;
    invoke-virtual { v3, v5 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;->setId(I)V
  .line 140
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mDualLabel:Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;
    sget v4, Lcom/techno/technoui/themes/lollipop/panel/R$drawable;->btn_borderless_rect:I
    invoke-virtual { v3, v4 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;->setBackgroundResource(I)V
  .line 141
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mDualLabel:Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;
    sget v4, Lcom/techno/technoui/themes/lollipop/panel/R$drawable;->qs_dual_tile_caret:I
    invoke-virtual { v0, v4 }, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;
    move-result-object v4
    invoke-virtual { v3, v4 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;->setFirstLineCaret(Landroid/graphics/drawable/Drawable;)V
  .line 142
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mDualLabel:Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;
    sget v4, Lcom/techno/technoui/themes/lollipop/panel/R$color;->qs_tile_text:I
    invoke-virtual { v0, v4 }, Landroid/content/res/Resources;->getColor(I)I
    move-result v4
    invoke-virtual { v3, v4 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;->setTextColor(I)V
  .line 143
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mDualLabel:Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;
    iget v4, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mDualTileVerticalPaddingPx:I
    iget v5, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mDualTileVerticalPaddingPx:I
    invoke-virtual { v3, v6, v4, v6, v5 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;->setPadding(IIII)V
  .line 144
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mDualLabel:Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;
    sget-object v4, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->CONDENSED:Landroid/graphics/Typeface;
    invoke-virtual { v3, v4 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;->setTypeface(Landroid/graphics/Typeface;)V
  .line 145
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mDualLabel:Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;
    sget v4, Lcom/techno/technoui/themes/lollipop/panel/R$dimen;->qs_tile_text_size:I
  .line 146
    invoke-virtual { v0, v4 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v0
    int-to-float v0, v0
  .line 145
    invoke-virtual { v3, v6, v0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;->setTextSize(IF)V
  .line 147
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mDualLabel:Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;
    invoke-virtual { v0, v7 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;->setClickable(Z)V
  .line 148
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mDualLabel:Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mClickSecondary:Landroid/view/View$OnClickListener;
    invoke-virtual { v0, v3 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 149
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mDualLabel:Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;
    invoke-virtual { v0, v7 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;->setFocusable(Z)V
  .line 150
    if-eqz v2, :L2
  .line 151
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mDualLabel:Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;
    invoke-virtual { v0, v2 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;->setText(Ljava/lang/CharSequence;)V
  :L2
  .line 153
    if-eqz v1, :L3
  .line 154
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mDualLabel:Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;->setContentDescription(Ljava/lang/CharSequence;)V
  :L3
  .line 156
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mDualLabel:Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->addView(Landroid/view/View;)V
  :L4
  .line 173
    return-void
  :L5
  .line 158
    new-instance v1, Landroid/widget/TextView;
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mContext:Landroid/content/Context;
    invoke-direct { v1, v3 }, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    iput-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mLabel:Landroid/widget/TextView;
  .line 159
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mLabel:Landroid/widget/TextView;
    invoke-virtual { v1, v5 }, Landroid/widget/TextView;->setId(I)V
  .line 160
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mLabel:Landroid/widget/TextView;
    sget v3, Lcom/techno/technoui/themes/lollipop/panel/R$color;->qs_tile_text:I
    invoke-virtual { v0, v3 }, Landroid/content/res/Resources;->getColor(I)I
    move-result v3
    invoke-virtual { v1, v3 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 161
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mLabel:Landroid/widget/TextView;
    invoke-virtual { v1, v7 }, Landroid/widget/TextView;->setGravity(I)V
  .line 162
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mLabel:Landroid/widget/TextView;
    const/4 v3, 2
    invoke-virtual { v1, v3 }, Landroid/widget/TextView;->setMinLines(I)V
  .line 163
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mLabel:Landroid/widget/TextView;
    invoke-virtual { v1, v6, v6, v6, v6 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 164
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mLabel:Landroid/widget/TextView;
    sget-object v3, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->CONDENSED:Landroid/graphics/Typeface;
    invoke-virtual { v1, v3 }, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V
  .line 165
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mLabel:Landroid/widget/TextView;
    sget v3, Lcom/techno/technoui/themes/lollipop/panel/R$dimen;->qs_tile_text_size:I
  .line 166
    invoke-virtual { v0, v3 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v0
    int-to-float v0, v0
  .line 165
    invoke-virtual { v1, v6, v0 }, Landroid/widget/TextView;->setTextSize(IF)V
  .line 167
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mLabel:Landroid/widget/TextView;
    invoke-virtual { v0, v6 }, Landroid/widget/TextView;->setClickable(Z)V
  .line 168
    if-eqz v2, :L6
  .line 169
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mLabel:Landroid/widget/TextView;
    invoke-virtual { v0, v2 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  :L6
  .line 171
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mLabel:Landroid/widget/TextView;
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->addView(Landroid/view/View;)V
    goto :L4
  :L7
    move-object v2, v0
    goto/16 :L1
  :L8
    move-object v0, v1
    goto/16 :L0
.end method

.method private setRipple(Landroid/graphics/drawable/RippleDrawable;)V
  .registers 4
  .prologue
  .line 206
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mRipple:Landroid/graphics/drawable/RippleDrawable;
  .line 207
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->getWidth()I
    move-result v0
    if-eqz v0, :L0
  .line 208
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->getWidth()I
    move-result v0
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->getHeight()I
    move-result v1
    invoke-direct { p0, v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->updateRippleSize(II)V
  :L0
  .line 210
    return-void
.end method

.method private updateRippleSize(II)V
  .registers 9
  .prologue
  .line 285
    div-int/lit8 v1, p1, 2
  .line 286
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mDual:Z
    if-eqz v0, :L1
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mIcon:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->getTop()I
    move-result v0
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mIcon:Landroid/view/View;
    invoke-virtual { v2 }, Landroid/view/View;->getHeight()I
    move-result v2
    div-int/lit8 v2, v2, 2
    add-int/2addr v0, v2
  :L0
  .line 287
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mIcon:Landroid/view/View;
    invoke-virtual { v2 }, Landroid/view/View;->getHeight()I
    move-result v2
    int-to-float v2, v2
    const/high16 v3, 0x3fa00000
    mul-float/2addr v2, v3
    float-to-int v2, v2
  .line 288
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mRipple:Landroid/graphics/drawable/RippleDrawable;
    sub-int v4, v1, v2
    sub-int v5, v0, v2
    add-int/2addr v1, v2
    add-int/2addr v0, v2
    invoke-virtual { v3, v4, v5, v1, v0 }, Landroid/graphics/drawable/RippleDrawable;->setHotspotBounds(IIII)V
  .line 289
    return-void
  :L1
  .line 286
    div-int/lit8 v0, p2, 2
    goto :L0
.end method

.method private updateTopPadding()V
  .registers 6
  .prologue
    const/high16 v4, 0x3f800000
  .line 102
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->getResources()Landroid/content/res/Resources;
    move-result-object v0
  .line 103
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$dimen;->qs_tile_padding_top:I
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v1
  .line 104
    sget v2, Lcom/techno/technoui/themes/lollipop/panel/R$dimen;->qs_tile_padding_top_large_text:I
    invoke-virtual { v0, v2 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v0
  .line 105
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->getResources()Landroid/content/res/Resources;
    move-result-object v2
    invoke-virtual { v2 }, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;
    move-result-object v2
    iget v2, v2, Landroid/content/res/Configuration;->fontScale:F
    const v3, 1067869798
    invoke-static { v2, v4, v3 }, Lcom/techno/technoui/themes/lollipop/panel/MathUtils;->constrain(FFF)F
    move-result v2
    sub-float/2addr v2, v4
    const v3, 1050253720
    div-float/2addr v2, v3
  .line 107
    sub-float v3, v4, v2
    int-to-float v1, v1
    mul-float/2addr v1, v3
    int-to-float v0, v0
    mul-float/2addr v0, v2
    add-float/2addr v0, v1
    invoke-static { v0 }, Ljava/lang/Math;->round(F)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mTilePaddingTopPx:I
  .line 108
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->requestLayout()V
  .line 109
    return-void
.end method

.method protected createIcon()Landroid/view/View;
  .registers 3
  .prologue
  .line 220
    new-instance v0, Landroid/widget/ImageView;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mContext:Landroid/content/Context;
    invoke-direct { v0, v1 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
  .line 221
    const v1, 16908294
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setId(I)V
  .line 222
    sget-object v1, Landroid/widget/ImageView$ScaleType;->CENTER_INSIDE:Landroid/widget/ImageView$ScaleType;
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V
  .line 223
    return-object v0
.end method

.method protected handleStateChanged(Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$State;)V
  .registers 4
  .prologue
  .line 296
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mIcon:Landroid/view/View;
    instance-of v0, v0, Landroid/widget/ImageView;
    if-eqz v0, :L0
  .line 297
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mIcon:Landroid/view/View;
    check-cast v0, Landroid/widget/ImageView;
    invoke-virtual { p0, v0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->setIcon(Landroid/widget/ImageView;Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$State;)V
  :L0
  .line 299
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mDual:Z
    if-eqz v0, :L2
  .line 300
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mDualLabel:Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;
    iget-object v1, p1, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$State;->label:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;->setText(Ljava/lang/CharSequence;)V
  .line 301
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mDualLabel:Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;
    iget-object v1, p1, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$State;->dualLabelContentDescription:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;->setContentDescription(Ljava/lang/CharSequence;)V
  .line 302
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mTopBackgroundView:Landroid/view/View;
    iget-object v1, p1, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$State;->contentDescription:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V
  :L1
  .line 307
    return-void
  :L2
  .line 304
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mLabel:Landroid/widget/TextView;
    iget-object v1, p1, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$State;->label:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 305
    iget-object v0, p1, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$State;->contentDescription:Ljava/lang/String;
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->setContentDescription(Ljava/lang/CharSequence;)V
    goto :L1
.end method

.method public init(Landroid/view/View$OnClickListener;Landroid/view/View$OnClickListener;Landroid/view/View$OnLongClickListener;)V
  .registers 4
  .prologue
  .line 214
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mClickPrimary:Landroid/view/View$OnClickListener;
  .line 215
    iput-object p2, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mClickSecondary:Landroid/view/View$OnClickListener;
  .line 216
    iput-object p3, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mLongClick:Landroid/view/View$OnLongClickListener;
  .line 217
    return-void
.end method

.method protected onConfigurationChanged(Landroid/content/res/Configuration;)V
  .registers 6
  .prologue
  .line 113
    invoke-super { p0, p1 }, Landroid/view/ViewGroup;->onConfigurationChanged(Landroid/content/res/Configuration;)V
  .line 114
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->updateTopPadding()V
  .line 115
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mLabel:Landroid/widget/TextView;
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$dimen;->qs_tile_text_size:I
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/FontSizeUtils;->updateFontSize(Landroid/widget/TextView;I)V
  .line 116
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mDualLabel:Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;
    if-eqz v0, :L0
  .line 117
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mDualLabel:Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;
    const/4 v1, 0
  .line 118
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->getResources()Landroid/content/res/Resources;
    move-result-object v2
    sget v3, Lcom/techno/technoui/themes/lollipop/panel/R$dimen;->qs_tile_text_size:I
    invoke-virtual { v2, v3 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v2
    int-to-float v2, v2
  .line 117
    invoke-virtual { v0, v1, v2 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;->setTextSize(IF)V
  :L0
  .line 120
    return-void
.end method

.method protected onLayout(ZIIII)V
  .registers 12
  .prologue
    const/4 v5, 0
  .line 260
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->getMeasuredWidth()I
    move-result v0
  .line 261
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->getMeasuredHeight()I
    move-result v1
  .line 263
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mTopBackgroundView:Landroid/view/View;
    iget v3, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mTileSpacingPx:I
    invoke-static { v2, v5, v3 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->layout(Landroid/view/View;II)V
  .line 266
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mTileSpacingPx:I
    add-int/2addr v2, v5
  .line 267
    iget v3, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mTilePaddingTopPx:I
    add-int/2addr v2, v3
  .line 268
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mIcon:Landroid/view/View;
    invoke-virtual { v3 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v3
    sub-int v3, v0, v3
    div-int/lit8 v3, v3, 2
  .line 269
    iget-object v4, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mIcon:Landroid/view/View;
    invoke-static { v4, v3, v2 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->layout(Landroid/view/View;II)V
  .line 270
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mRipple:Landroid/graphics/drawable/RippleDrawable;
    if-eqz v2, :L0
  .line 271
    invoke-direct { p0, v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->updateRippleSize(II)V
  :L0
  .line 274
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mIcon:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->getBottom()I
    move-result v0
  .line 275
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mTilePaddingBelowIconPx:I
    add-int/2addr v0, v1
  .line 276
    iget-boolean v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mDual:Z
    if-eqz v1, :L1
  .line 277
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mDivider:Landroid/view/View;
    invoke-static { v1, v5, v0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->layout(Landroid/view/View;II)V
  .line 278
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mDivider:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->getBottom()I
    move-result v0
  :L1
  .line 280
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->labelView()Landroid/view/View;
    move-result-object v1
    invoke-static { v1, v5, v0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->layout(Landroid/view/View;II)V
  .line 281
    return-void
.end method

.method protected onMeasure(II)V
  .registers 9
  .prologue
    const/high16 v5, 0x80000000
  .line 240
    invoke-static { p1 }, Landroid/view/View$MeasureSpec;->getSize(I)I
    move-result v0
  .line 241
    invoke-static { p2 }, Landroid/view/View$MeasureSpec;->getSize(I)I
    move-result v1
  .line 242
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mIconSizePx:I
    invoke-static { v2 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->exactly(I)I
    move-result v2
  .line 243
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mIcon:Landroid/view/View;
    invoke-static { v0, v5 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v4
    invoke-virtual { v3, v4, v2 }, Landroid/view/View;->measure(II)V
  .line 244
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->labelView()Landroid/view/View;
    move-result-object v2
    invoke-static { v1, v5 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v3
    invoke-virtual { v2, p1, v3 }, Landroid/view/View;->measure(II)V
  .line 245
    iget-boolean v2, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mDual:Z
    if-eqz v2, :L0
  .line 246
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mDivider:Landroid/view/View;
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mDivider:Landroid/view/View;
    invoke-virtual { v3 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v3
    iget v3, v3, Landroid/view/ViewGroup$LayoutParams;->height:I
    invoke-static { v3 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->exactly(I)I
    move-result v3
    invoke-virtual { v2, p1, v3 }, Landroid/view/View;->measure(II)V
  :L0
  .line 248
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mIconSizePx:I
    iget v3, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mTilePaddingBelowIconPx:I
    add-int/2addr v2, v3
    iget v3, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mTilePaddingTopPx:I
    add-int/2addr v2, v3
    invoke-static { v2 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->exactly(I)I
    move-result v2
  .line 250
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mTopBackgroundView:Landroid/view/View;
    invoke-virtual { v3, p1, v2 }, Landroid/view/View;->measure(II)V
  .line 251
    invoke-virtual { p0, v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->setMeasuredDimension(II)V
  .line 252
    return-void
.end method

.method public onStateChanged(Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$State;)V
  .registers 4
  .prologue
  .line 326
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mHandler:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView$H;
    const/4 v1, 1
    invoke-virtual { v0, v1, p1 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView$H;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/os/Message;->sendToTarget()V
  .line 327
    return-void
.end method

.method public setDual(Z)Z
  .registers 8
  .prologue
    const/4 v5, 0
    const/4 v2, 1
    const/4 v3, 0
  .line 176
    iget-boolean v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mDual:Z
    if-eq p1, v0, :L6
    move v1, v2
  :L0
  .line 177
    iput-boolean p1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mDual:Z
  .line 178
    if-eqz v1, :L1
  .line 179
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->recreateLabel()V
  :L1
  .line 181
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mTileBackground:Landroid/graphics/drawable/Drawable;
    instance-of v0, v0, Landroid/graphics/drawable/RippleDrawable;
    if-eqz v0, :L2
  .line 182
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mTileBackground:Landroid/graphics/drawable/Drawable;
    check-cast v0, Landroid/graphics/drawable/RippleDrawable;
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->setRipple(Landroid/graphics/drawable/RippleDrawable;)V
  :L2
  .line 184
    if-eqz p1, :L7
  .line 185
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mTopBackgroundView:Landroid/view/View;
    iget-object v4, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mClickPrimary:Landroid/view/View$OnClickListener;
    invoke-virtual { v0, v4 }, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 186
    invoke-virtual { p0, v5 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 187
    invoke-virtual { p0, v3 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->setClickable(Z)V
  .line 188
    const/4 v0, 2
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->setImportantForAccessibility(I)V
  .line 189
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mTopBackgroundView:Landroid/view/View;
    iget-object v4, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mTileBackground:Landroid/graphics/drawable/Drawable;
    invoke-virtual { v0, v4 }, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V
  :L3
  .line 198
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mTopBackgroundView:Landroid/view/View;
    invoke-virtual { v0, p1 }, Landroid/view/View;->setFocusable(Z)V
  .line 199
    if-nez p1, :L8
  :L4
    invoke-virtual { p0, v2 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->setFocusable(Z)V
  .line 200
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mDivider:Landroid/view/View;
    if-eqz p1, :L9
  :L5
    invoke-virtual { v0, v3 }, Landroid/view/View;->setVisibility(I)V
  .line 201
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->postInvalidate()V
  .line 202
    return v1
  :L6
    move v1, v3
  .line 176
    goto :L0
  :L7
  .line 191
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mTopBackgroundView:Landroid/view/View;
    invoke-virtual { v0, v5 }, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 192
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mTopBackgroundView:Landroid/view/View;
    invoke-virtual { v0, v3 }, Landroid/view/View;->setClickable(Z)V
  .line 193
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mClickPrimary:Landroid/view/View$OnClickListener;
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 194
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mLongClick:Landroid/view/View$OnLongClickListener;
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V
  .line 195
    invoke-virtual { p0, v2 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->setImportantForAccessibility(I)V
  .line 196
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mTileBackground:Landroid/graphics/drawable/Drawable;
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->setBackground(Landroid/graphics/drawable/Drawable;)V
    goto :L3
  :L8
    move v2, v3
  .line 199
    goto :L4
  :L9
  .line 200
    const/16 v3, 8
    goto :L5
.end method

.method protected setIcon(Landroid/widget/ImageView;Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$State;)V
  .registers 6
  .prologue
  .line 310
    iget-object v0, p2, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$State;->icon:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$Icon;
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$id;->qs_icon_tag:I
    invoke-virtual { p1, v1 }, Landroid/widget/ImageView;->getTag(I)Ljava/lang/Object;
    move-result-object v1
    invoke-static { v0, v1 }, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L2
  .line 311
    iget-object v0, p2, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$State;->icon:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$Icon;
    if-eqz v0, :L3
    iget-object v0, p2, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$State;->icon:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$Icon;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;->mContext:Landroid/content/Context;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$Icon;->getDrawable(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;
    move-result-object v0
  :L0
  .line 312
    if-eqz v0, :L1
    iget-boolean v1, p2, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$State;->autoMirrorDrawable:Z
    if-eqz v1, :L1
  .line 313
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Landroid/graphics/drawable/Drawable;->setAutoMirrored(Z)V
  :L1
  .line 315
    invoke-virtual { p1, v0 }, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
  .line 316
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$id;->qs_icon_tag:I
    iget-object v2, p2, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$State;->icon:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$Icon;
    invoke-virtual { p1, v1, v2 }, Landroid/widget/ImageView;->setTag(ILjava/lang/Object;)V
  .line 317
    instance-of v1, v0, Landroid/graphics/drawable/Animatable;
    if-eqz v1, :L2
  .line 318
    invoke-virtual { p1 }, Landroid/widget/ImageView;->isShown()Z
    move-result v1
    if-nez v1, :L2
  .line 319
    check-cast v0, Landroid/graphics/drawable/Animatable;
    invoke-interface { v0 }, Landroid/graphics/drawable/Animatable;->stop()V
  :L2
  .line 323
    return-void
  :L3
  .line 311
    const/4 v0, 0
    goto :L0
.end method
