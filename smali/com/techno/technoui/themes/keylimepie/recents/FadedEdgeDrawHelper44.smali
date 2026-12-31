.class public Lcom/techno/technoui/themes/keylimepie/recents/FadedEdgeDrawHelper44;
.super Ljava/lang/Object;
.source "FadedEdgeDrawHelper44.java"

.field public final static OPTIMIZE_SW_RENDERED_RECENTS:Z = true

.field public final static USE_DARK_FADE_IN_HW_ACCELERATED_MODE:Z = true

.field private mBlackPaint:Landroid/graphics/Paint;

.field private mFade:Landroid/graphics/LinearGradient;

.field private mFadeMatrix:Landroid/graphics/Matrix;

.field private mFadePaint:Landroid/graphics/Paint;

.field private mFadingEdgeLength:I

.field private mIsVertical:Z

.field private mScrollView:Landroid/view/View;

.field private mSoftwareRendered:Z

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;Landroid/view/View;Z)V
  .registers 8
  .prologue
    const/4 v2, 0
  .line 43
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 25
    iput-boolean v2, p0, Lcom/techno/technoui/themes/keylimepie/recents/FadedEdgeDrawHelper44;->mSoftwareRendered:Z
  .line 44
    iput-object p3, p0, Lcom/techno/technoui/themes/keylimepie/recents/FadedEdgeDrawHelper44;->mScrollView:Landroid/view/View;
  .line 45
    const/4 v0, 1
    new-array v0, v0, [I
    const v1, 16842976
    aput v1, v0, v2
    invoke-virtual { p1, p2, v0 }, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;
    move-result-object v0
  .line 47
    invoke-static { p1 }, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/view/ViewConfiguration;->getScaledFadingEdgeLength()I
    move-result v1
  .line 46
    invoke-virtual { v0, v2, v1 }, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I
    move-result v1
    iput v1, p0, Lcom/techno/technoui/themes/keylimepie/recents/FadedEdgeDrawHelper44;->mFadingEdgeLength:I
  .line 48
    invoke-virtual { v0 }, Landroid/content/res/TypedArray;->recycle()V
  .line 49
    iput-boolean p4, p0, Lcom/techno/technoui/themes/keylimepie/recents/FadedEdgeDrawHelper44;->mIsVertical:Z
  .line 50
    return-void
.end method

.method public static create(Landroid/content/Context;Landroid/util/AttributeSet;Landroid/view/View;Z)Lcom/techno/technoui/themes/keylimepie/recents/FadedEdgeDrawHelper44;
  .registers 7
  .prologue
  .line 33
    invoke-virtual { p0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    const-string v1, "bool"
    const-string v2, "rk44_config_recents_interface_for_tablets"
  .line 34
    invoke-static { p0, v1, v2 }, Lcom/techno/technoui/themes/keylimepie/recents/Rk;->r(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getBoolean(I)Z
    move-result v0
  .line 35
    if-nez v0, :L1
  .line 36
    new-instance v0, Lcom/techno/technoui/themes/keylimepie/recents/FadedEdgeDrawHelper44;
    invoke-direct { v0, p0, p1, p2, p3 }, Lcom/techno/technoui/themes/keylimepie/recents/FadedEdgeDrawHelper44;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;Landroid/view/View;Z)V
  :L0
  .line 38
    return-object v0
  :L1
    const/4 v0, 0
    goto :L0
.end method

.method public addViewCallback(Landroid/view/View;)V
  .registers 5
  .prologue
  .line 63
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/FadedEdgeDrawHelper44;->mSoftwareRendered:Z
    if-eqz v0, :L0
  .line 65
    invoke-virtual { p1 }, Landroid/view/View;->getTag()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;
  .line 66
    iget-object v1, v0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;->labelView:Landroid/widget/TextView;
    const/4 v2, 1
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setDrawingCacheEnabled(Z)V
  .line 67
    iget-object v0, v0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$ViewHolder;->labelView:Landroid/widget/TextView;
    invoke-virtual { v0 }, Landroid/widget/TextView;->buildDrawingCache()V
  :L0
  .line 69
    return-void
.end method

.method public drawCallback(Landroid/graphics/Canvas;IIIIIIFFFFI)V
  .registers 28
  .prologue
  .line 76
    iget-boolean v1, p0, Lcom/techno/technoui/themes/keylimepie/recents/FadedEdgeDrawHelper44;->mSoftwareRendered:Z
    if-eqz v1, :L0
  :L0
  .line 78
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/recents/FadedEdgeDrawHelper44;->mFadePaint:Landroid/graphics/Paint;
    if-nez v1, :L1
  .line 79
    new-instance v1, Landroid/graphics/Paint;
    invoke-direct { v1 }, Landroid/graphics/Paint;-><init>()V
    iput-object v1, p0, Lcom/techno/technoui/themes/keylimepie/recents/FadedEdgeDrawHelper44;->mFadePaint:Landroid/graphics/Paint;
  .line 80
    new-instance v1, Landroid/graphics/Matrix;
    invoke-direct { v1 }, Landroid/graphics/Matrix;-><init>()V
    iput-object v1, p0, Lcom/techno/technoui/themes/keylimepie/recents/FadedEdgeDrawHelper44;->mFadeMatrix:Landroid/graphics/Matrix;
  .line 83
    new-instance v1, Landroid/graphics/LinearGradient;
    const/4 v2, 0
    const/4 v3, 0
    const/4 v4, 0
    const/high16 v5, 0x3f800000
    const/high16 v6, 0xcc000000
    const/4 v7, 0
    sget-object v8, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;
    invoke-direct/range { v1 .. v8 }, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V
    iput-object v1, p0, Lcom/techno/technoui/themes/keylimepie/recents/FadedEdgeDrawHelper44;->mFade:Landroid/graphics/LinearGradient;
  .line 85
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/recents/FadedEdgeDrawHelper44;->mFadePaint:Landroid/graphics/Paint;
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/recents/FadedEdgeDrawHelper44;->mFade:Landroid/graphics/LinearGradient;
    invoke-virtual { v1, v2 }, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;
  :L1
  .line 89
    const/4 v6, 0
  .line 90
    const/4 v5, 0
  .line 91
    const/4 v13, 0
  .line 92
    const/4 v12, 0
  .line 94
    const/4 v3, 0
  .line 95
    const/4 v2, 0
  .line 96
    const/4 v11, 0
  .line 97
    const/4 v10, 0
  .line 99
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/recents/FadedEdgeDrawHelper44;->mFadingEdgeLength:I
    int-to-float v14, v1
  .line 100
    float-to-int v1, v14
  .line 104
    iget-boolean v4, p0, Lcom/techno/technoui/themes/keylimepie/recents/FadedEdgeDrawHelper44;->mIsVertical:Z
    if-eqz v4, :L2
    add-int v4, p4, v1
    sub-int v7, p5, v1
    if-le v4, v7, :L2
  .line 105
    sub-int v1, p5, p4
    div-int/lit8 v1, v1, 2
  :L2
  .line 109
    iget-boolean v4, p0, Lcom/techno/technoui/themes/keylimepie/recents/FadedEdgeDrawHelper44;->mIsVertical:Z
    if-nez v4, :L20
    add-int v4, p2, v1
    sub-int v7, p3, v1
    if-le v4, v7, :L20
  .line 110
    sub-int v1, p3, p2
    div-int/lit8 v1, v1, 2
    move v7, v1
  :L3
  .line 113
    iget-boolean v1, p0, Lcom/techno/technoui/themes/keylimepie/recents/FadedEdgeDrawHelper44;->mIsVertical:Z
    if-eqz v1, :L19
  .line 114
    const/4 v1, 0
    const/high16 v2, 0x3f800000
    move/from16 v0, p8
    invoke-static { v2, v0 }, Ljava/lang/Math;->min(FF)F
    move-result v2
    invoke-static { v1, v2 }, Ljava/lang/Math;->max(FF)F
    move-result v4
  .line 115
    mul-float v1, v4, v14
    const/high16 v2, 0x3f800000
    cmpl-float v1, v1, v2
    if-lez v1, :L15
    const/4 v1, 1
  :L4
  .line 116
    const/4 v2, 0
    const/high16 v3, 0x3f800000
    move/from16 v0, p9
    invoke-static { v3, v0 }, Ljava/lang/Math;->min(FF)F
    move-result v3
    invoke-static { v2, v3 }, Ljava/lang/Math;->max(FF)F
    move-result v3
  .line 117
    mul-float v2, v3, v14
    const/high16 v5, 0x3f800000
    cmpl-float v2, v2, v5
    if-lez v2, :L16
    const/4 v2, 1
  :L5
    move v8, v3
    move v9, v2
  :L6
  .line 120
    iget-boolean v2, p0, Lcom/techno/technoui/themes/keylimepie/recents/FadedEdgeDrawHelper44;->mIsVertical:Z
    if-nez v2, :L9
  .line 121
    const/4 v2, 0
    const/high16 v3, 0x3f800000
    move/from16 v0, p10
    invoke-static { v3, v0 }, Ljava/lang/Math;->min(FF)F
    move-result v3
    invoke-static { v2, v3 }, Ljava/lang/Math;->max(FF)F
    move-result v6
  .line 122
    mul-float v2, v6, v14
    const/high16 v3, 0x3f800000
    cmpl-float v2, v2, v3
    if-lez v2, :L17
    const/4 v2, 1
  :L7
  .line 123
    const/4 v3, 0
    const/high16 v5, 0x3f800000
    move/from16 v0, p11
    invoke-static { v5, v0 }, Ljava/lang/Math;->min(FF)F
    move-result v5
    invoke-static { v3, v5 }, Ljava/lang/Math;->max(FF)F
    move-result v5
  .line 124
    mul-float v3, v5, v14
    const/high16 v10, 0x3f800000
    cmpl-float v3, v3, v10
    if-lez v3, :L18
    const/4 v3, 1
  :L8
    move v10, v5
    move v11, v6
    move v12, v3
    move v13, v2
  :L9
  .line 127
    if-eqz v1, :L11
  .line 128
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/recents/FadedEdgeDrawHelper44;->mFadeMatrix:Landroid/graphics/Matrix;
    const/high16 v2, 0x3f800000
    mul-float v3, v14, v4
    invoke-virtual { v1, v2, v3 }, Landroid/graphics/Matrix;->setScale(FF)V
  .line 129
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/recents/FadedEdgeDrawHelper44;->mFadeMatrix:Landroid/graphics/Matrix;
    move/from16 v0, p2
    int-to-float v2, v0
    move/from16 v0, p4
    int-to-float v3, v0
    invoke-virtual { v1, v2, v3 }, Landroid/graphics/Matrix;->postTranslate(FF)Z
  .line 130
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/recents/FadedEdgeDrawHelper44;->mFade:Landroid/graphics/LinearGradient;
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/recents/FadedEdgeDrawHelper44;->mFadeMatrix:Landroid/graphics/Matrix;
    invoke-virtual { v1, v2 }, Landroid/graphics/LinearGradient;->setLocalMatrix(Landroid/graphics/Matrix;)V
  .line 131
    move/from16 v0, p2
    int-to-float v2, v0
    move/from16 v0, p4
    int-to-float v3, v0
    move/from16 v0, p3
    int-to-float v4, v0
    add-int v1, p4, v7
    int-to-float v5, v1
    iget-object v6, p0, Lcom/techno/technoui/themes/keylimepie/recents/FadedEdgeDrawHelper44;->mFadePaint:Landroid/graphics/Paint;
    move-object/from16 v1, p1
    invoke-virtual/range { v1 .. v6 }, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V
  .line 133
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/recents/FadedEdgeDrawHelper44;->mBlackPaint:Landroid/graphics/Paint;
    if-nez v1, :L10
  .line 135
    new-instance v1, Landroid/graphics/Paint;
    invoke-direct { v1 }, Landroid/graphics/Paint;-><init>()V
    iput-object v1, p0, Lcom/techno/technoui/themes/keylimepie/recents/FadedEdgeDrawHelper44;->mBlackPaint:Landroid/graphics/Paint;
  .line 136
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/recents/FadedEdgeDrawHelper44;->mBlackPaint:Landroid/graphics/Paint;
    const/high16 v2, 0xff000000
    invoke-virtual { v1, v2 }, Landroid/graphics/Paint;->setColor(I)V
  :L10
  .line 138
    move/from16 v0, p2
    int-to-float v2, v0
    sub-int v1, p4, p12
    int-to-float v3, v1
    move/from16 v0, p3
    int-to-float v4, v0
    move/from16 v0, p4
    int-to-float v5, v0
    iget-object v6, p0, Lcom/techno/technoui/themes/keylimepie/recents/FadedEdgeDrawHelper44;->mBlackPaint:Landroid/graphics/Paint;
    move-object/from16 v1, p1
    invoke-virtual/range { v1 .. v6 }, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V
  :L11
  .line 141
    if-eqz v9, :L12
  .line 142
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/recents/FadedEdgeDrawHelper44;->mFadeMatrix:Landroid/graphics/Matrix;
    const/high16 v2, 0x3f800000
    mul-float v3, v14, v8
    invoke-virtual { v1, v2, v3 }, Landroid/graphics/Matrix;->setScale(FF)V
  .line 143
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/recents/FadedEdgeDrawHelper44;->mFadeMatrix:Landroid/graphics/Matrix;
    const/high16 v2, 0x43340000
    invoke-virtual { v1, v2 }, Landroid/graphics/Matrix;->postRotate(F)Z
  .line 144
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/recents/FadedEdgeDrawHelper44;->mFadeMatrix:Landroid/graphics/Matrix;
    move/from16 v0, p2
    int-to-float v2, v0
    move/from16 v0, p5
    int-to-float v3, v0
    invoke-virtual { v1, v2, v3 }, Landroid/graphics/Matrix;->postTranslate(FF)Z
  .line 145
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/recents/FadedEdgeDrawHelper44;->mFade:Landroid/graphics/LinearGradient;
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/recents/FadedEdgeDrawHelper44;->mFadeMatrix:Landroid/graphics/Matrix;
    invoke-virtual { v1, v2 }, Landroid/graphics/LinearGradient;->setLocalMatrix(Landroid/graphics/Matrix;)V
  .line 146
    move/from16 v0, p2
    int-to-float v2, v0
    sub-int v1, p5, v7
    int-to-float v3, v1
    move/from16 v0, p3
    int-to-float v4, v0
    move/from16 v0, p5
    int-to-float v5, v0
    iget-object v6, p0, Lcom/techno/technoui/themes/keylimepie/recents/FadedEdgeDrawHelper44;->mFadePaint:Landroid/graphics/Paint;
    move-object/from16 v1, p1
    invoke-virtual/range { v1 .. v6 }, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V
  :L12
  .line 149
    if-eqz v13, :L13
  .line 150
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/recents/FadedEdgeDrawHelper44;->mFadeMatrix:Landroid/graphics/Matrix;
    const/high16 v2, 0x3f800000
    mul-float v3, v14, v11
    invoke-virtual { v1, v2, v3 }, Landroid/graphics/Matrix;->setScale(FF)V
  .line 151
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/recents/FadedEdgeDrawHelper44;->mFadeMatrix:Landroid/graphics/Matrix;
    const/high16 v2, 0xc2b40000
    invoke-virtual { v1, v2 }, Landroid/graphics/Matrix;->postRotate(F)Z
  .line 152
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/recents/FadedEdgeDrawHelper44;->mFadeMatrix:Landroid/graphics/Matrix;
    move/from16 v0, p2
    int-to-float v2, v0
    move/from16 v0, p4
    int-to-float v3, v0
    invoke-virtual { v1, v2, v3 }, Landroid/graphics/Matrix;->postTranslate(FF)Z
  .line 153
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/recents/FadedEdgeDrawHelper44;->mFade:Landroid/graphics/LinearGradient;
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/recents/FadedEdgeDrawHelper44;->mFadeMatrix:Landroid/graphics/Matrix;
    invoke-virtual { v1, v2 }, Landroid/graphics/LinearGradient;->setLocalMatrix(Landroid/graphics/Matrix;)V
  .line 154
    move/from16 v0, p2
    int-to-float v2, v0
    move/from16 v0, p4
    int-to-float v3, v0
    add-int v1, p2, v7
    int-to-float v4, v1
    move/from16 v0, p5
    int-to-float v5, v0
    iget-object v6, p0, Lcom/techno/technoui/themes/keylimepie/recents/FadedEdgeDrawHelper44;->mFadePaint:Landroid/graphics/Paint;
    move-object/from16 v1, p1
    invoke-virtual/range { v1 .. v6 }, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V
  :L13
  .line 157
    if-eqz v12, :L14
  .line 158
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/recents/FadedEdgeDrawHelper44;->mFadeMatrix:Landroid/graphics/Matrix;
    const/high16 v2, 0x3f800000
    mul-float v3, v14, v10
    invoke-virtual { v1, v2, v3 }, Landroid/graphics/Matrix;->setScale(FF)V
  .line 159
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/recents/FadedEdgeDrawHelper44;->mFadeMatrix:Landroid/graphics/Matrix;
    const/high16 v2, 0x42b40000
    invoke-virtual { v1, v2 }, Landroid/graphics/Matrix;->postRotate(F)Z
  .line 160
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/recents/FadedEdgeDrawHelper44;->mFadeMatrix:Landroid/graphics/Matrix;
    move/from16 v0, p3
    int-to-float v2, v0
    move/from16 v0, p4
    int-to-float v3, v0
    invoke-virtual { v1, v2, v3 }, Landroid/graphics/Matrix;->postTranslate(FF)Z
  .line 161
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/recents/FadedEdgeDrawHelper44;->mFade:Landroid/graphics/LinearGradient;
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/recents/FadedEdgeDrawHelper44;->mFadeMatrix:Landroid/graphics/Matrix;
    invoke-virtual { v1, v2 }, Landroid/graphics/LinearGradient;->setLocalMatrix(Landroid/graphics/Matrix;)V
  .line 162
    sub-int v1, p3, v7
    int-to-float v2, v1
    move/from16 v0, p4
    int-to-float v3, v0
    move/from16 v0, p3
    int-to-float v4, v0
    move/from16 v0, p5
    int-to-float v5, v0
    iget-object v6, p0, Lcom/techno/technoui/themes/keylimepie/recents/FadedEdgeDrawHelper44;->mFadePaint:Landroid/graphics/Paint;
    move-object/from16 v1, p1
    invoke-virtual/range { v1 .. v6 }, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V
  :L14
  .line 165
    return-void
  :L15
  .line 115
    const/4 v1, 0
    goto/16 :L4
  :L16
  .line 117
    const/4 v2, 0
    goto/16 :L5
  :L17
  .line 122
    const/4 v2, 0
    goto/16 :L7
  :L18
  .line 124
    const/4 v3, 0
    goto/16 :L8
  :L19
    move v8, v2
    move v4, v3
    move v9, v5
    move v1, v6
    goto/16 :L6
  :L20
    move v7, v1
    goto/16 :L3
.end method

.method public getHorizontalFadingEdgeLength()I
  .registers 2
  .prologue
  .line 172
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/FadedEdgeDrawHelper44;->mFadingEdgeLength:I
    return v0
.end method

.method public getVerticalFadingEdgeLength()I
  .registers 2
  .prologue
  .line 168
    iget v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/FadedEdgeDrawHelper44;->mFadingEdgeLength:I
    return v0
.end method

.method public onAttachedToWindowCallback(Landroid/widget/LinearLayout;Z)V
  .registers 5
  .prologue
    const/4 v1, 0
  .line 54
    if-nez p2, :L2
    const/4 v0, 1
  :L0
    iput-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/FadedEdgeDrawHelper44;->mSoftwareRendered:Z
  .line 55
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/FadedEdgeDrawHelper44;->mSoftwareRendered:Z
    if-eqz v0, :L1
  :L1
  .line 57
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/FadedEdgeDrawHelper44;->mScrollView:Landroid/view/View;
    invoke-virtual { v0, v1 }, Landroid/view/View;->setVerticalFadingEdgeEnabled(Z)V
  .line 58
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/FadedEdgeDrawHelper44;->mScrollView:Landroid/view/View;
    invoke-virtual { v0, v1 }, Landroid/view/View;->setHorizontalFadingEdgeEnabled(Z)V
  .line 60
    return-void
  :L2
    move v0, v1
  .line 54
    goto :L0
.end method
