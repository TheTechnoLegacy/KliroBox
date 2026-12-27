.class public Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;
.super Landroid/widget/LinearLayout;
.source "QSDualTileLabel.java"

.field private final mContext:Landroid/content/Context;

.field private final mFirstLine:Landroid/widget/TextView;

.field private final mFirstLineCaret:Landroid/widget/ImageView;

.field private final mHorizontalPaddingPx:I

.field private final mSecondLine:Landroid/widget/TextView;

.field private mText:Ljava/lang/String;

.field private final mUpdateText:Ljava/lang/Runnable;

.method public constructor <init>(Landroid/content/Context;)V
  .registers 6
  .prologue
    const/4 v3, 0
  .line 54
    invoke-direct { p0, p1 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
  .line 196
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel$2;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel$2;-><init>(Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;->mUpdateText:Ljava/lang/Runnable;
  .line 55
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;->mContext:Landroid/content/Context;
  .line 56
    const/4 v0, 1
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;->setOrientation(I)V
  .line 58
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;->mContext:Landroid/content/Context;
    invoke-virtual { v0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    sget v1, Lcom/techno/technoui/themes/lollipop/panel/R$dimen;->qs_dual_tile_padding_horizontal:I
  .line 59
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;->mHorizontalPaddingPx:I
  .line 61
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;->initTextView()Landroid/widget/TextView;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;->mFirstLine:Landroid/widget/TextView;
  .line 62
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;->mFirstLine:Landroid/widget/TextView;
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;->mHorizontalPaddingPx:I
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;->mHorizontalPaddingPx:I
    invoke-virtual { v0, v1, v3, v2, v3 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 63
    new-instance v0, Landroid/widget/LinearLayout;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;->mContext:Landroid/content/Context;
    invoke-direct { v0, v1 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
  .line 64
    invoke-virtual { v0, v3, v3, v3, v3 }, Landroid/widget/LinearLayout;->setPadding(IIII)V
  .line 65
    invoke-virtual { v0, v3 }, Landroid/widget/LinearLayout;->setOrientation(I)V
  .line 66
    invoke-virtual { v0, v3 }, Landroid/widget/LinearLayout;->setClickable(Z)V
  .line 67
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V
  .line 68
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;->mFirstLine:Landroid/widget/TextView;
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 69
    new-instance v1, Landroid/widget/ImageView;
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;->mContext:Landroid/content/Context;
    invoke-direct { v1, v2 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
    iput-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;->mFirstLineCaret:Landroid/widget/ImageView;
  .line 70
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;->mFirstLineCaret:Landroid/widget/ImageView;
    sget-object v2, Landroid/widget/ImageView$ScaleType;->MATRIX:Landroid/widget/ImageView$ScaleType;
    invoke-virtual { v1, v2 }, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V
  .line 71
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;->mFirstLineCaret:Landroid/widget/ImageView;
    invoke-virtual { v1, v3 }, Landroid/widget/ImageView;->setClickable(Z)V
  .line 72
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;->mFirstLineCaret:Landroid/widget/ImageView;
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
  .line 73
    invoke-static { }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;->newLinearLayoutParams()Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v1
    invoke-virtual { p0, v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 75
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;->initTextView()Landroid/widget/TextView;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;->mSecondLine:Landroid/widget/TextView;
  .line 76
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;->mSecondLine:Landroid/widget/TextView;
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;->mHorizontalPaddingPx:I
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;->mHorizontalPaddingPx:I
    invoke-virtual { v0, v1, v3, v2, v3 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 77
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;->mSecondLine:Landroid/widget/TextView;
    sget-object v1, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V
  .line 78
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;->mSecondLine:Landroid/widget/TextView;
    const/16 v1, 8
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 79
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;->mSecondLine:Landroid/widget/TextView;
    invoke-static { }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;->newLinearLayoutParams()Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v1
    invoke-virtual { p0, v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 81
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel$1;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel$1;-><init>(Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;)V
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V
  .line 90
    return-void
.end method

.method static synthetic access$000(Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;)V
  .registers 1
  .prologue
  .line 43
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;->rescheduleUpdateText()V
    return-void
.end method

.method static synthetic access$100(Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;)V
  .registers 1
  .prologue
  .line 43
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;->updateText()V
    return-void
.end method

.method private initTextView()Landroid/widget/TextView;
  .registers 4
  .prologue
    const/4 v2, 0
  .line 109
    new-instance v0, Landroid/widget/TextView;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;->mContext:Landroid/content/Context;
    invoke-direct { v0, v1 }, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
  .line 110
    invoke-virtual { v0, v2, v2, v2, v2 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 111
    const/16 v1, 16
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setGravity(I)V
  .line 112
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setSingleLine(Z)V
  .line 113
    invoke-virtual { v0, v2 }, Landroid/widget/TextView;->setClickable(Z)V
  .line 114
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V
  .line 115
    return-object v0
.end method

.method private static newLinearLayoutParams()Landroid/widget/LinearLayout$LayoutParams;
  .registers 2
  .prologue
    const/4 v1, -2
  .line 93
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v0, v1, v1 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
  .line 95
    const/4 v1, 1
    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->gravity:I
  .line 96
    return-object v0
.end method

.method private rescheduleUpdateText()V
  .registers 2
  .prologue
  .line 148
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;->mUpdateText:Ljava/lang/Runnable;
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;->removeCallbacks(Ljava/lang/Runnable;)Z
  .line 149
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;->mUpdateText:Ljava/lang/Runnable;
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;->post(Ljava/lang/Runnable;)Z
  .line 150
    return-void
.end method

.method private updateText()V
  .registers 11
  .prologue
    const/16 v5, 8
    const/4 v6, -1
    const/4 v4, 0
    const/4 v1, 1
    const/4 v2, 0
  .line 153
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;->getWidth()I
    move-result v0
    if-nez v0, :L1
  :L0
  .line 194
    return-void
  :L1
  .line 154
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;->mText:Ljava/lang/String;
    invoke-static { v0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    if-eqz v0, :L2
  .line 155
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;->mFirstLine:Landroid/widget/TextView;
    invoke-virtual { v0, v4 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 156
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;->mSecondLine:Landroid/widget/TextView;
    invoke-virtual { v0, v4 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 157
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;->mSecondLine:Landroid/widget/TextView;
    invoke-virtual { v0, v5 }, Landroid/widget/TextView;->setVisibility(I)V
    goto :L0
  :L2
  .line 160
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;->getWidth()I
    move-result v0
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;->mFirstLineCaret:Landroid/widget/ImageView;
    invoke-virtual { v3 }, Landroid/widget/ImageView;->getWidth()I
    move-result v3
    sub-int/2addr v0, v3
    iget v3, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;->mHorizontalPaddingPx:I
    sub-int/2addr v0, v3
  .line 161
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;->getPaddingLeft()I
    move-result v3
    sub-int/2addr v0, v3
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;->getPaddingRight()I
    move-result v3
    sub-int/2addr v0, v3
    int-to-float v7, v0
  .line 162
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;->mFirstLine:Landroid/widget/TextView;
    invoke-virtual { v0 }, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;
    move-result-object v0
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;->mText:Ljava/lang/String;
    invoke-virtual { v0, v3 }, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F
    move-result v0
  .line 163
    cmpg-float v0, v0, v7
    if-gtz v0, :L3
  .line 164
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;->mFirstLine:Landroid/widget/TextView;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;->mText:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 165
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;->mSecondLine:Landroid/widget/TextView;
    invoke-virtual { v0, v4 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 166
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;->mSecondLine:Landroid/widget/TextView;
    invoke-virtual { v0, v5 }, Landroid/widget/TextView;->setVisibility(I)V
    goto :L0
  :L3
  .line 169
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;->mText:Ljava/lang/String;
    invoke-virtual { v0 }, Ljava/lang/String;->length()I
    move-result v8
    move v4, v1
    move v5, v2
    move v3, v6
  :L4
  .line 173
    if-ge v4, v8, :L13
  .line 174
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;->mFirstLine:Landroid/widget/TextView;
    invoke-virtual { v0 }, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;
    move-result-object v0
    iget-object v9, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;->mText:Ljava/lang/String;
    invoke-virtual { v9, v2, v4 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v9
    invoke-virtual { v0, v9 }, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F
    move-result v0
  .line 175
    cmpl-float v0, v0, v7
    if-lez v0, :L10
    move v0, v1
  :L5
  .line 176
    iget-object v9, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;->mText:Ljava/lang/String;
    invoke-virtual { v9, v4 }, Ljava/lang/String;->charAt(I)C
    move-result v9
    invoke-static { v9 }, Ljava/lang/Character;->isWhitespace(C)Z
    move-result v9
    if-eqz v9, :L11
  .line 177
    if-nez v5, :L6
    if-nez v0, :L6
    move v3, v4
  :L6
    move v5, v1
  :L7
  .line 184
    if-eqz v0, :L12
    move v0, v3
  :L8
  .line 188
    if-ne v0, v6, :L9
  .line 189
    add-int/lit8 v0, v4, -1
  :L9
  .line 191
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;->mFirstLine:Landroid/widget/TextView;
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;->mText:Ljava/lang/String;
    invoke-virtual { v3, v2, v0 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v1, v3 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 192
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;->mSecondLine:Landroid/widget/TextView;
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;->mText:Ljava/lang/String;
    invoke-virtual { v3, v0 }, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v1, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 193
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;->mSecondLine:Landroid/widget/TextView;
    invoke-virtual { v0, v2 }, Landroid/widget/TextView;->setVisibility(I)V
    goto/16 :L0
  :L10
    move v0, v2
  .line 175
    goto :L5
  :L11
    move v5, v2
  .line 182
    goto :L7
  :L12
  .line 173
    add-int/lit8 v4, v4, 1
    goto :L4
  :L13
    move v0, v3
    goto :L8
.end method

.method public getText()Ljava/lang/String;
  .registers 2
  .prologue
  .line 126
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;->mText:Ljava/lang/String;
    return-object v0
.end method

.method public setFirstLineCaret(Landroid/graphics/drawable/Drawable;)V
  .registers 5
  .prologue
    const/4 v2, 0
  .line 100
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;->mFirstLineCaret:Landroid/widget/ImageView;
    invoke-virtual { v0, p1 }, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
  .line 101
    if-eqz p1, :L0
  .line 102
    invoke-virtual { p1 }, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I
    move-result v0
  .line 103
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;->mFirstLine:Landroid/widget/TextView;
    invoke-virtual { v1, v0 }, Landroid/widget/TextView;->setMinHeight(I)V
  .line 104
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;->mFirstLine:Landroid/widget/TextView;
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;->mHorizontalPaddingPx:I
    invoke-virtual { v0, v1, v2, v2, v2 }, Landroid/widget/TextView;->setPadding(IIII)V
  :L0
  .line 106
    return-void
.end method

.method public setText(Ljava/lang/CharSequence;)V
  .registers 4
  .prologue
  .line 119
    if-nez p1, :L2
    const/4 v0, 0
  :L0
  .line 120
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;->mText:Ljava/lang/String;
    invoke-static { v0, v1 }, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L3
  :L1
  .line 123
    return-void
  :L2
  .line 119
    invoke-interface { p1 }, Ljava/lang/CharSequence;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v0
    goto :L0
  :L3
  .line 121
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;->mText:Ljava/lang/String;
  .line 122
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;->rescheduleUpdateText()V
    goto :L1
.end method

.method public setTextColor(I)V
  .registers 3
  .prologue
  .line 136
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;->mFirstLine:Landroid/widget/TextView;
    invoke-virtual { v0, p1 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 137
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;->mSecondLine:Landroid/widget/TextView;
    invoke-virtual { v0, p1 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 138
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;->rescheduleUpdateText()V
  .line 139
    return-void
.end method

.method public setTextSize(IF)V
  .registers 4
  .prologue
  .line 130
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;->mFirstLine:Landroid/widget/TextView;
    invoke-virtual { v0, p1, p2 }, Landroid/widget/TextView;->setTextSize(IF)V
  .line 131
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;->mSecondLine:Landroid/widget/TextView;
    invoke-virtual { v0, p1, p2 }, Landroid/widget/TextView;->setTextSize(IF)V
  .line 132
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;->rescheduleUpdateText()V
  .line 133
    return-void
.end method

.method public setTypeface(Landroid/graphics/Typeface;)V
  .registers 3
  .prologue
  .line 142
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;->mFirstLine:Landroid/widget/TextView;
    invoke-virtual { v0, p1 }, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V
  .line 143
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;->mSecondLine:Landroid/widget/TextView;
    invoke-virtual { v0, p1 }, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V
  .line 144
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSDualTileLabel;->rescheduleUpdateText()V
  .line 145
    return-void
.end method
