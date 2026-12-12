.class final Lcom/techno/technoui/l51/L51Qs$Tile;
.super Landroid/view/ViewGroup;
.source "L51Qs.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/l51/L51Qs;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 16
  name = "Tile"
.end annotation

.field col:I

.field final divider:Landroid/view/View;

.field final dual:Z

.field final icon:Landroid/widget/ImageView;

.field iconName:Ljava/lang/String;

.field final iconPx:I

.field final id:Ljava/lang/String;

.field final label:Landroid/widget/TextView;

.field final padBelow:I

.field final padTop:I

.field ripple:Landroid/graphics/drawable/RippleDrawable;

.field row:I

.field final spacing:I

.field final synthetic this$0:Lcom/techno/technoui/l51/L51Qs;

.field final top:Landroid/view/View;

.method constructor <init>(Lcom/techno/technoui/l51/L51Qs;Landroid/content/Context;Ljava/lang/String;)V
  .registers 13
  .prologue
    const/high16 v8, 0x3f800000
    const/4 v7, 2
    const/4 v6, 0
    const/4 v2, 1
    const/4 v1, 0
  .line 67
    iput-object p1, p0, Lcom/techno/technoui/l51/L51Qs$Tile;->this$0:Lcom/techno/technoui/l51/L51Qs;
  .line 68
    invoke-direct { p0, p2 }, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;)V
  .line 69
    iput-object p3, p0, Lcom/techno/technoui/l51/L51Qs$Tile;->id:Ljava/lang/String;
  .line 70
    const-string v0, "wifi"
    invoke-virtual { v0, p3 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L0
    const-string v0, "bt"
    invoke-virtual { v0, p3 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L0
    const-string v0, "cell"
    invoke-virtual { v0, p3 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L5
  :L0
    move v0, v2
  :L1
    iput-boolean v0, p0, Lcom/techno/technoui/l51/L51Qs$Tile;->dual:Z
  .line 71
    const/high16 v0, 0x41e00000
    invoke-static { p2, v0 }, Lcom/techno/technoui/l51/L51Res;->dp(Landroid/content/Context;F)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/l51/L51Qs$Tile;->iconPx:I
  .line 72
    const/high16 v0, 0x40800000
    invoke-static { p2, v0 }, Lcom/techno/technoui/l51/L51Res;->dp(Landroid/content/Context;F)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/l51/L51Qs$Tile;->spacing:I
  .line 73
    const/high16 v0, 0x41600000
    invoke-static { p2, v0 }, Lcom/techno/technoui/l51/L51Res;->dp(Landroid/content/Context;F)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/l51/L51Qs$Tile;->padTop:I
  .line 74
    const/high16 v0, 0x41400000
    invoke-static { p2, v0 }, Lcom/techno/technoui/l51/L51Res;->dp(Landroid/content/Context;F)I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/l51/L51Qs$Tile;->padBelow:I
  .line 75
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/l51/L51Qs$Tile;->setClipChildren(Z)V
  .line 76
    new-instance v0, Landroid/view/View;
    invoke-direct { v0, p2 }, Landroid/view/View;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/techno/technoui/l51/L51Qs$Tile;->top:Landroid/view/View;
  .line 77
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Qs$Tile;->top:Landroid/view/View;
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/l51/L51Qs$Tile;->addView(Landroid/view/View;)V
  .line 78
    new-instance v0, Landroid/widget/ImageView;
    invoke-direct { v0, p2 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/techno/technoui/l51/L51Qs$Tile;->icon:Landroid/widget/ImageView;
  .line 79
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Qs$Tile;->icon:Landroid/widget/ImageView;
    sget-object v3, Landroid/widget/ImageView$ScaleType;->CENTER_INSIDE:Landroid/widget/ImageView$ScaleType;
    invoke-virtual { v0, v3 }, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V
  .line 80
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Qs$Tile;->icon:Landroid/widget/ImageView;
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/l51/L51Qs$Tile;->addView(Landroid/view/View;)V
  .line 81
    new-instance v0, Landroid/view/View;
    invoke-direct { v0, p2 }, Landroid/view/View;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/techno/technoui/l51/L51Qs$Tile;->divider:Landroid/view/View;
  .line 82
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Qs$Tile;->divider:Landroid/view/View;
    const v3, 704643071
    invoke-virtual { v0, v3 }, Landroid/view/View;->setBackgroundColor(I)V
  .line 83
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Qs$Tile;->divider:Landroid/view/View;
    new-instance v3, Landroid/view/ViewGroup$LayoutParams;
    const/4 v4, -1
    invoke-static { p2, v8 }, Lcom/techno/technoui/l51/L51Res;->dp(Landroid/content/Context;F)I
    move-result v5
    invoke-direct { v3, v4, v5 }, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V
    invoke-virtual { v0, v3 }, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  .line 84
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Qs$Tile;->divider:Landroid/view/View;
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/l51/L51Qs$Tile;->addView(Landroid/view/View;)V
  .line 85
    new-instance v0, Landroid/widget/TextView;
    invoke-direct { v0, p2 }, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/techno/technoui/l51/L51Qs$Tile;->label:Landroid/widget/TextView;
  .line 86
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Qs$Tile;->label:Landroid/widget/TextView;
    const v3, -1275068417
    invoke-virtual { v0, v3 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 87
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Qs$Tile;->label:Landroid/widget/TextView;
    invoke-virtual { v0, v2 }, Landroid/widget/TextView;->setGravity(I)V
  .line 88
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Qs$Tile;->label:Landroid/widget/TextView;
    invoke-virtual { v0, v7 }, Landroid/widget/TextView;->setMinLines(I)V
  .line 89
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Qs$Tile;->label:Landroid/widget/TextView;
    invoke-virtual { v0, v7 }, Landroid/widget/TextView;->setMaxLines(I)V
  .line 90
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Qs$Tile;->label:Landroid/widget/TextView;
    sget-object v3, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;
    invoke-virtual { v0, v3 }, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V
  .line 91
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Qs$Tile;->label:Landroid/widget/TextView;
    const-string v3, "sans-serif-condensed"
    invoke-static { v3, v1 }, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;
    move-result-object v3
    invoke-virtual { v0, v3 }, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V
  .line 92
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Qs$Tile;->label:Landroid/widget/TextView;
    const/high16 v3, 0x41400000
    invoke-static { p2, v3 }, Lcom/techno/technoui/l51/L51Res;->dp(Landroid/content/Context;F)I
    move-result v3
    int-to-float v3, v3
    mul-float/2addr v3, v8
    invoke-virtual { p2 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v4
    invoke-virtual { v4 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v4
    iget v4, v4, Landroid/util/DisplayMetrics;->scaledDensity:F
    invoke-virtual { p2 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v5
    invoke-virtual { v5 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v5
    iget v5, v5, Landroid/util/DisplayMetrics;->density:F
    div-float/2addr v4, v5
    mul-float/2addr v3, v4
    invoke-virtual { v0, v1, v3 }, Landroid/widget/TextView;->setTextSize(IF)V
  .line 93
    iget-boolean v0, p0, Lcom/techno/technoui/l51/L51Qs$Tile;->dual:Z
    if-eqz v0, :L3
  .line 94
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Qs$Tile;->label:Landroid/widget/TextView;
    const/high16 v3, 0x41000000
    invoke-static { p2, v3 }, Lcom/techno/technoui/l51/L51Res;->dp(Landroid/content/Context;F)I
    move-result v3
    const/high16 v4, 0x41000000
    invoke-static { p2, v4 }, Lcom/techno/technoui/l51/L51Res;->dp(Landroid/content/Context;F)I
    move-result v4
    invoke-virtual { v0, v1, v3, v1, v4 }, Landroid/widget/TextView;->setPadding(IIII)V
  .line 95
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Qs$Tile;->label:Landroid/widget/TextView;
    invoke-virtual { v0, v2 }, Landroid/widget/TextView;->setMinLines(I)V
  .line 96
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Qs$Tile;->label:Landroid/widget/TextView;
    invoke-virtual { v0, v7 }, Landroid/widget/TextView;->setMaxLines(I)V
  .line 97
    const-string v0, "qs_dual_tile_caret"
    invoke-static { p2, v0 }, Lcom/techno/technoui/l51/L51Res;->drawable(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    move-result-object v0
  .line 98
    if-eqz v0, :L2
  .line 99
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Qs$Tile;->label:Landroid/widget/TextView;
    invoke-virtual { v1, v6, v6, v0, v6 }, Landroid/widget/TextView;->setCompoundDrawablesWithIntrinsicBounds(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V
  .line 100
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Qs$Tile;->label:Landroid/widget/TextView;
    const/high16 v1, 0x40000000
    invoke-static { p2, v1 }, Lcom/techno/technoui/l51/L51Res;->dp(Landroid/content/Context;F)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setCompoundDrawablePadding(I)V
  :L2
  .line 102
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Qs$Tile;->label:Landroid/widget/TextView;
    invoke-virtual { v0, v2 }, Landroid/widget/TextView;->setClickable(Z)V
  .line 103
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Qs$Tile;->label:Landroid/widget/TextView;
    new-instance v1, Lcom/techno/technoui/l51/L51Qs$Tile$1;
    invoke-direct { v1, p0, p1 }, Lcom/techno/technoui/l51/L51Qs$Tile$1;-><init>(Lcom/techno/technoui/l51/L51Qs$Tile;Lcom/techno/technoui/l51/L51Qs;)V
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  :L3
  .line 110
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Qs$Tile;->label:Landroid/widget/TextView;
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/l51/L51Qs$Tile;->addView(Landroid/view/View;)V
  .line 111
    new-instance v0, Landroid/graphics/drawable/RippleDrawable;
    const v1, 872415231
    invoke-static { v1 }, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;
    move-result-object v1
    invoke-direct { v0, v1, v6, v6 }, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V
    iput-object v0, p0, Lcom/techno/technoui/l51/L51Qs$Tile;->ripple:Landroid/graphics/drawable/RippleDrawable;
  .line 112
    new-instance v0, Lcom/techno/technoui/l51/L51Qs$Tile$2;
    invoke-direct { v0, p0, p1 }, Lcom/techno/technoui/l51/L51Qs$Tile$2;-><init>(Lcom/techno/technoui/l51/L51Qs$Tile;Lcom/techno/technoui/l51/L51Qs;)V
  .line 118
    iget-boolean v1, p0, Lcom/techno/technoui/l51/L51Qs$Tile;->dual:Z
    if-eqz v1, :L6
  .line 119
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Qs$Tile;->top:Landroid/view/View;
    iget-object v3, p0, Lcom/techno/technoui/l51/L51Qs$Tile;->ripple:Landroid/graphics/drawable/RippleDrawable;
    invoke-virtual { v1, v3 }, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V
  .line 120
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Qs$Tile;->top:Landroid/view/View;
    invoke-virtual { v1, v2 }, Landroid/view/View;->setClickable(Z)V
  .line 121
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Qs$Tile;->top:Landroid/view/View;
    invoke-virtual { v1, v0 }, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 122
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Qs$Tile;->top:Landroid/view/View;
    new-instance v1, Lcom/techno/technoui/l51/L51Qs$Tile$3;
    invoke-direct { v1, p0, p1 }, Lcom/techno/technoui/l51/L51Qs$Tile$3;-><init>(Lcom/techno/technoui/l51/L51Qs$Tile;Lcom/techno/technoui/l51/L51Qs;)V
    invoke-virtual { v0, v1 }, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V
  :L4
  .line 142
    return-void
  :L5
    move v0, v1
  .line 70
    goto/16 :L1
  :L6
  .line 130
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Qs$Tile;->divider:Landroid/view/View;
    const/16 v3, 8
    invoke-virtual { v1, v3 }, Landroid/view/View;->setVisibility(I)V
  .line 131
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Qs$Tile;->ripple:Landroid/graphics/drawable/RippleDrawable;
    invoke-virtual { p0, v1 }, Lcom/techno/technoui/l51/L51Qs$Tile;->setBackground(Landroid/graphics/drawable/Drawable;)V
  .line 132
    invoke-virtual { p0, v2 }, Lcom/techno/technoui/l51/L51Qs$Tile;->setClickable(Z)V
  .line 133
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/l51/L51Qs$Tile;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 134
    new-instance v0, Lcom/techno/technoui/l51/L51Qs$Tile$4;
    invoke-direct { v0, p0, p1 }, Lcom/techno/technoui/l51/L51Qs$Tile$4;-><init>(Lcom/techno/technoui/l51/L51Qs$Tile;Lcom/techno/technoui/l51/L51Qs;)V
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/l51/L51Qs$Tile;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V
    goto :L4
.end method

.method lay(Landroid/view/View;II)V
  .registers 6
  .prologue
  .line 187
    invoke-virtual { p1 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v0
    add-int/2addr v0, p2
    invoke-virtual { p1 }, Landroid/view/View;->getMeasuredHeight()I
    move-result v1
    add-int/2addr v1, p3
    invoke-virtual { p1, p2, p3, v0, v1 }, Landroid/view/View;->layout(IIII)V
  .line 188
    return-void
.end method

.method protected onLayout(ZIIII)V
  .registers 13
  .prologue
    const/4 v6, 0
  .line 170
    invoke-virtual { p0 }, Lcom/techno/technoui/l51/L51Qs$Tile;->getMeasuredWidth()I
    move-result v0
    invoke-virtual { p0 }, Lcom/techno/technoui/l51/L51Qs$Tile;->getMeasuredHeight()I
    move-result v1
  .line 171
    iget-object v2, p0, Lcom/techno/technoui/l51/L51Qs$Tile;->top:Landroid/view/View;
    iget v3, p0, Lcom/techno/technoui/l51/L51Qs$Tile;->spacing:I
    invoke-virtual { p0, v2, v6, v3 }, Lcom/techno/technoui/l51/L51Qs$Tile;->lay(Landroid/view/View;II)V
  .line 172
    iget v2, p0, Lcom/techno/technoui/l51/L51Qs$Tile;->spacing:I
    iget v3, p0, Lcom/techno/technoui/l51/L51Qs$Tile;->padTop:I
    add-int/2addr v2, v3
  .line 173
    iget-object v3, p0, Lcom/techno/technoui/l51/L51Qs$Tile;->icon:Landroid/widget/ImageView;
    iget-object v4, p0, Lcom/techno/technoui/l51/L51Qs$Tile;->icon:Landroid/widget/ImageView;
    invoke-virtual { v4 }, Landroid/widget/ImageView;->getMeasuredWidth()I
    move-result v4
    sub-int v4, v0, v4
    div-int/lit8 v4, v4, 2
    invoke-virtual { p0, v3, v4, v2 }, Lcom/techno/technoui/l51/L51Qs$Tile;->lay(Landroid/view/View;II)V
  .line 174
    div-int/lit8 v2, v0, 2
  .line 175
    iget-boolean v0, p0, Lcom/techno/technoui/l51/L51Qs$Tile;->dual:Z
    if-eqz v0, :L2
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Qs$Tile;->icon:Landroid/widget/ImageView;
    invoke-virtual { v0 }, Landroid/widget/ImageView;->getTop()I
    move-result v0
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Qs$Tile;->icon:Landroid/widget/ImageView;
    invoke-virtual { v1 }, Landroid/widget/ImageView;->getHeight()I
    move-result v1
    div-int/lit8 v1, v1, 2
    add-int/2addr v0, v1
  :L0
  .line 176
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Qs$Tile;->icon:Landroid/widget/ImageView;
    invoke-virtual { v1 }, Landroid/widget/ImageView;->getHeight()I
    move-result v1
    int-to-float v1, v1
    const/high16 v3, 0x3fa00000
    mul-float/2addr v1, v3
    float-to-int v1, v1
  .line 177
    iget-object v3, p0, Lcom/techno/technoui/l51/L51Qs$Tile;->ripple:Landroid/graphics/drawable/RippleDrawable;
    sub-int v4, v2, v1
    sub-int v5, v0, v1
    add-int/2addr v2, v1
    add-int/2addr v0, v1
    invoke-virtual { v3, v4, v5, v2, v0 }, Landroid/graphics/drawable/RippleDrawable;->setHotspotBounds(IIII)V
  .line 178
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Qs$Tile;->icon:Landroid/widget/ImageView;
    invoke-virtual { v0 }, Landroid/widget/ImageView;->getBottom()I
    move-result v0
    iget v1, p0, Lcom/techno/technoui/l51/L51Qs$Tile;->padBelow:I
    add-int/2addr v0, v1
  .line 179
    iget-boolean v1, p0, Lcom/techno/technoui/l51/L51Qs$Tile;->dual:Z
    if-eqz v1, :L1
  .line 180
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Qs$Tile;->divider:Landroid/view/View;
    invoke-virtual { p0, v1, v6, v0 }, Lcom/techno/technoui/l51/L51Qs$Tile;->lay(Landroid/view/View;II)V
  .line 181
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Qs$Tile;->divider:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->getBottom()I
    move-result v0
  :L1
  .line 183
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Qs$Tile;->label:Landroid/widget/TextView;
    invoke-virtual { p0, v1, v6, v0 }, Lcom/techno/technoui/l51/L51Qs$Tile;->lay(Landroid/view/View;II)V
  .line 184
    return-void
  :L2
  .line 175
    div-int/lit8 v0, v1, 2
    goto :L0
.end method

.method protected onMeasure(II)V
  .registers 10
  .prologue
    const/high16 v6, 0x80000000
    const/high16 v5, 0x40000000
  .line 158
    invoke-static { p1 }, Landroid/view/View$MeasureSpec;->getSize(I)I
    move-result v0
    invoke-static { p2 }, Landroid/view/View$MeasureSpec;->getSize(I)I
    move-result v1
  .line 159
    iget-object v2, p0, Lcom/techno/technoui/l51/L51Qs$Tile;->icon:Landroid/widget/ImageView;
    invoke-static { v0, v6 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v3
    iget v4, p0, Lcom/techno/technoui/l51/L51Qs$Tile;->iconPx:I
    invoke-static { v4, v5 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v4
    invoke-virtual { v2, v3, v4 }, Landroid/widget/ImageView;->measure(II)V
  .line 160
    iget-object v2, p0, Lcom/techno/technoui/l51/L51Qs$Tile;->label:Landroid/widget/TextView;
    invoke-static { v1, v6 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v3
    invoke-virtual { v2, p1, v3 }, Landroid/widget/TextView;->measure(II)V
  .line 161
    iget-boolean v2, p0, Lcom/techno/technoui/l51/L51Qs$Tile;->dual:Z
    if-eqz v2, :L0
  .line 162
    iget-object v2, p0, Lcom/techno/technoui/l51/L51Qs$Tile;->divider:Landroid/view/View;
    invoke-virtual { p0 }, Lcom/techno/technoui/l51/L51Qs$Tile;->getContext()Landroid/content/Context;
    move-result-object v3
    const/high16 v4, 0x3f800000
    invoke-static { v3, v4 }, Lcom/techno/technoui/l51/L51Res;->dp(Landroid/content/Context;F)I
    move-result v3
    invoke-static { v3, v5 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v3
    invoke-virtual { v2, p1, v3 }, Landroid/view/View;->measure(II)V
  :L0
  .line 164
    iget-object v2, p0, Lcom/techno/technoui/l51/L51Qs$Tile;->top:Landroid/view/View;
    iget v3, p0, Lcom/techno/technoui/l51/L51Qs$Tile;->iconPx:I
    iget v4, p0, Lcom/techno/technoui/l51/L51Qs$Tile;->padBelow:I
    add-int/2addr v3, v4
    iget v4, p0, Lcom/techno/technoui/l51/L51Qs$Tile;->padTop:I
    add-int/2addr v3, v4
    invoke-static { v3, v5 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v3
    invoke-virtual { v2, p1, v3 }, Landroid/view/View;->measure(II)V
  .line 165
    invoke-virtual { p0, v0, v1 }, Lcom/techno/technoui/l51/L51Qs$Tile;->setMeasuredDimension(II)V
  .line 166
    return-void
.end method

.method set(Ljava/lang/String;Ljava/lang/String;)V
  .registers 5
  .prologue
  .line 145
    invoke-virtual { p0 }, Lcom/techno/technoui/l51/L51Qs$Tile;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0, p1 }, Lcom/techno/technoui/l51/L51Res;->drawable(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    move-result-object v0
  .line 146
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Qs$Tile;->iconName:Ljava/lang/String;
    invoke-virtual { p1, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :L0
  .line 147
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Qs$Tile;->icon:Landroid/widget/ImageView;
    invoke-virtual { v1, v0 }, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
  .line 148
    iput-object p1, p0, Lcom/techno/technoui/l51/L51Qs$Tile;->iconName:Ljava/lang/String;
  .line 149
    instance-of v1, v0, Landroid/graphics/drawable/AnimatedVectorDrawable;
    if-eqz v1, :L0
    const-string v1, "_animation"
    invoke-virtual { p1, v1 }, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :L0
  .line 150
    check-cast v0, Landroid/graphics/drawable/AnimatedVectorDrawable;
    invoke-virtual { v0 }, Landroid/graphics/drawable/AnimatedVectorDrawable;->start()V
  :L0
  .line 153
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Qs$Tile;->label:Landroid/widget/TextView;
    invoke-virtual { v0, p2 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 154
    return-void
.end method
