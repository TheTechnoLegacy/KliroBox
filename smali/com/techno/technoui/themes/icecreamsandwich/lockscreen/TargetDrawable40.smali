.class public Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;
.super Ljava/lang/Object;
.source "TargetDrawable40.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40$DrawableWithAlpha;
  }
.end annotation

.field private final static DEBUG:Z = false

.field public final static STATE_ACTIVE:[I

.field public final static STATE_FOCUSED:[I

.field public final static STATE_INACTIVE:[I

.field private final static TAG:Ljava/lang/String; = "TargetDrawable40"

.field private mAlpha:F

.field private mDrawable:Landroid/graphics/drawable/Drawable;

.field private mEnabled:Z

.field private mH:I

.field private mPositionX:F

.field private mPositionY:F

.field private final mResourceId:I

.field private mScaleX:F

.field private mScaleY:F

.field private mTranslationX:F

.field private mTranslationY:F

.field private mW:I

.method static constructor <clinit>()V
  .registers 2
  .prologue
    const/4 v1, 2
  .line 30
    new-array v0, v1, [I
    fill-array-data v0, :L0
    sput-object v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->STATE_ACTIVE:[I
  .line 32
    new-array v0, v1, [I
    fill-array-data v0, :L1
    sput-object v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->STATE_INACTIVE:[I
  .line 34
    const/4 v0, 3
    new-array v0, v0, [I
    fill-array-data v0, :L2
    sput-object v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->STATE_FOCUSED:[I
    return-void
  .line 30
  .line 32
  .line 34
  :L0
  .array-data 4
    0x101009e
    0x10100a2
  .end array-data
  :L1
  .array-data 4
    0x101009e
    0xfefeff5e
  .end array-data
  :L2
  .array-data 4
    0x101009e
    0xfefeff5e
    0x101009c
  .end array-data
.end method

.method public constructor <init>(Landroid/content/res/Resources;I)V
  .registers 5
  .prologue
    const/high16 v1, 0x3f800000
    const/4 v0, 0
  .line 79
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 38
    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->mTranslationX:F
  .line 39
    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->mTranslationY:F
  .line 40
    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->mPositionX:F
  .line 41
    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->mPositionY:F
  .line 42
    iput v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->mScaleX:F
  .line 43
    iput v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->mScaleY:F
  .line 44
    iput v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->mAlpha:F
  .line 46
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->mEnabled:Z
  .line 80
    iput p2, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->mResourceId:I
  .line 81
    invoke-virtual { p0, p1, p2 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->setDrawable(Landroid/content/res/Resources;I)V
  .line 82
    return-void
.end method

.method public constructor <init>(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;)V
  .registers 4
  .prologue
    const/high16 v1, 0x3f800000
    const/4 v0, 0
  .line 94
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 38
    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->mTranslationX:F
  .line 39
    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->mTranslationY:F
  .line 40
    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->mPositionX:F
  .line 41
    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->mPositionY:F
  .line 42
    iput v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->mScaleX:F
  .line 43
    iput v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->mScaleY:F
  .line 44
    iput v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->mAlpha:F
  .line 46
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->mEnabled:Z
  .line 95
    iget v0, p1, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->mResourceId:I
    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->mResourceId:I
  .line 97
    iget-object v0, p1, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->mDrawable:Landroid/graphics/drawable/Drawable;
    if-eqz v0, :L1
    iget-object v0, p1, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->mDrawable:Landroid/graphics/drawable/Drawable;
    invoke-virtual { v0 }, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;
    move-result-object v0
  :L0
    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->mDrawable:Landroid/graphics/drawable/Drawable;
  .line 98
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->resizeDrawables()V
  .line 99
    sget-object v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->STATE_INACTIVE:[I
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->setState([I)V
  .line 100
    return-void
  :L1
  .line 97
    const/4 v0, 0
    goto :L0
.end method

.method private resizeDrawables()V
  .registers 9
  .prologue
    const/4 v2, 0
  .line 154
    iput v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->mW:I
  .line 155
    iput v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->mH:I
  .line 156
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->mDrawable:Landroid/graphics/drawable/Drawable;
    instance-of v0, v0, Landroid/graphics/drawable/StateListDrawable;
    if-eqz v0, :L7
  .line 157
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->mDrawable:Landroid/graphics/drawable/Drawable;
    check-cast v0, Landroid/graphics/drawable/StateListDrawable;
  .line 159
    invoke-virtual { v0 }, Landroid/graphics/drawable/StateListDrawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;
    move-result-object v1
    check-cast v1, Landroid/graphics/drawable/DrawableContainer$DrawableContainerState;
  .line 160
    invoke-virtual { v1 }, Landroid/graphics/drawable/DrawableContainer$DrawableContainerState;->getChildren()[Landroid/graphics/drawable/Drawable;
    move-result-object v3
  .line 161
    invoke-virtual { v1 }, Landroid/graphics/drawable/DrawableContainer$DrawableContainerState;->getChildCount()I
    move-result v4
    move v1, v2
  :L0
  .line 162
    if-ge v1, v4, :L2
  .line 163
    aget-object v5, v3, v1
    if-eqz v5, :L1
  .line 164
    iget v5, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->mW:I
    aget-object v6, v3, v1
    invoke-virtual { v6 }, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I
    move-result v6
    invoke-static { v5, v6 }, Ljava/lang/Math;->max(II)I
    move-result v5
    iput v5, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->mW:I
  .line 165
    iget v5, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->mH:I
    aget-object v6, v3, v1
    invoke-virtual { v6 }, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I
    move-result v6
    invoke-static { v5, v6 }, Ljava/lang/Math;->max(II)I
    move-result v5
    iput v5, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->mH:I
  :L1
  .line 162
    add-int/lit8 v1, v1, 1
    goto :L0
  :L2
    move v1, v2
  :L3
  .line 168
    if-ge v1, v4, :L5
  .line 169
    aget-object v5, v3, v1
    if-eqz v5, :L4
  .line 170
    aget-object v5, v3, v1
    iget v6, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->mW:I
    iget v7, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->mH:I
    invoke-virtual { v5, v2, v2, v6, v7 }, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V
  :L4
  .line 168
    add-int/lit8 v1, v1, 1
    goto :L3
  :L5
  .line 173
    iget v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->mW:I
    iget v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->mH:I
    invoke-virtual { v0, v2, v2, v1, v3 }, Landroid/graphics/drawable/StateListDrawable;->setBounds(IIII)V
  :L6
  .line 179
    return-void
  :L7
  .line 174
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->mDrawable:Landroid/graphics/drawable/Drawable;
    if-eqz v0, :L6
  .line 175
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->mDrawable:Landroid/graphics/drawable/Drawable;
    invoke-virtual { v0 }, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->mW:I
  .line 176
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->mDrawable:Landroid/graphics/drawable/Drawable;
    invoke-virtual { v0 }, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I
    move-result v0
    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->mH:I
  .line 177
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->mDrawable:Landroid/graphics/drawable/Drawable;
    iget v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->mW:I
    iget v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->mH:I
    invoke-virtual { v0, v2, v2, v1, v3 }, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V
    goto :L6
.end method

.method public draw(Landroid/graphics/Canvas;)V
  .registers 7
  .prologue
    const/high16 v4, 0xbf000000
  .line 248
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->mDrawable:Landroid/graphics/drawable/Drawable;
    if-eqz v0, :L0
    iget-boolean v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->mEnabled:Z
    if-nez v0, :L1
  :L0
  .line 258
    return-void
  :L1
  .line 251
    const/4 v0, 1
    invoke-virtual { p1, v0 }, Landroid/graphics/Canvas;->save(I)I
  .line 252
    iget v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->mScaleX:F
    iget v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->mScaleY:F
    iget v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->mPositionX:F
    iget v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->mPositionY:F
    invoke-virtual { p1, v0, v1, v2, v3 }, Landroid/graphics/Canvas;->scale(FFFF)V
  .line 253
    iget v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->mTranslationX:F
    iget v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->mPositionX:F
    add-float/2addr v0, v1
    iget v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->mTranslationY:F
    iget v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->mPositionY:F
    add-float/2addr v1, v2
    invoke-virtual { p1, v0, v1 }, Landroid/graphics/Canvas;->translate(FF)V
  .line 254
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->getWidth()I
    move-result v0
    int-to-float v0, v0
    mul-float/2addr v0, v4
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->getHeight()I
    move-result v1
    int-to-float v1, v1
    mul-float/2addr v1, v4
    invoke-virtual { p1, v0, v1 }, Landroid/graphics/Canvas;->translate(FF)V
  .line 255
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->mDrawable:Landroid/graphics/drawable/Drawable;
    iget v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->mAlpha:F
    const/high16 v2, 0x437f0000
    mul-float/2addr v1, v2
    invoke-static { v1 }, Ljava/lang/Math;->round(F)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/graphics/drawable/Drawable;->setAlpha(I)V
  .line 256
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->mDrawable:Landroid/graphics/drawable/Drawable;
    invoke-virtual { v0, p1 }, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V
  .line 257
    invoke-virtual { p1 }, Landroid/graphics/Canvas;->restore()V
    goto :L0
.end method

.method public getAlpha()F
  .registers 2
  .prologue
  .line 220
    iget v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->mAlpha:F
    return v0
.end method

.method public getHeight()I
  .registers 2
  .prologue
  .line 244
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->mDrawable:Landroid/graphics/drawable/Drawable;
    if-eqz v0, :L1
    iget v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->mH:I
  :L0
    return v0
  :L1
    const/4 v0, 0
    goto :L0
.end method

.method public getPositionX()F
  .registers 2
  .prologue
  .line 232
    iget v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->mPositionX:F
    return v0
.end method

.method public getPositionY()F
  .registers 2
  .prologue
  .line 236
    iget v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->mPositionY:F
    return v0
.end method

.method public getResourceId()I
  .registers 2
  .prologue
  .line 265
    iget v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->mResourceId:I
    return v0
.end method

.method public getScaleX()F
  .registers 2
  .prologue
  .line 212
    iget v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->mScaleX:F
    return v0
.end method

.method public getScaleY()F
  .registers 2
  .prologue
  .line 216
    iget v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->mScaleY:F
    return v0
.end method

.method public getWidth()I
  .registers 2
  .prologue
  .line 240
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->mDrawable:Landroid/graphics/drawable/Drawable;
    if-eqz v0, :L1
    iget v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->mW:I
  :L0
    return v0
  :L1
    const/4 v0, 0
    goto :L0
.end method

.method public getX()F
  .registers 2
  .prologue
  .line 204
    iget v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->mPositionX:F
    return v0
.end method

.method public getY()F
  .registers 2
  .prologue
  .line 208
    iget v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->mPositionY:F
    return v0
.end method

.method public hasState([I)Z
  .registers 3
  .prologue
  .line 110
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->mDrawable:Landroid/graphics/drawable/Drawable;
    instance-of v0, v0, Landroid/graphics/drawable/StateListDrawable;
    if-eqz v0, :L1
  .line 111
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->mDrawable:Landroid/graphics/drawable/Drawable;
    check-cast v0, Landroid/graphics/drawable/StateListDrawable;
  .line 113
    const/4 v0, 1
  :L0
  .line 115
    return v0
  :L1
    const/4 v0, 0
    goto :L0
.end method

.method public isActive()Z
  .registers 6
  .prologue
    const/4 v1, 0
  .line 124
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->mDrawable:Landroid/graphics/drawable/Drawable;
    instance-of v0, v0, Landroid/graphics/drawable/StateListDrawable;
    if-eqz v0, :L1
  .line 125
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->mDrawable:Landroid/graphics/drawable/Drawable;
    check-cast v0, Landroid/graphics/drawable/StateListDrawable;
  .line 126
    invoke-virtual { v0 }, Landroid/graphics/drawable/StateListDrawable;->getState()[I
    move-result-object v2
    move v0, v1
  :L0
  .line 127
    array-length v3, v2
    if-ge v0, v3, :L1
  .line 128
    aget v3, v2, v0
    const v4, 16842908
    if-ne v3, v4, :L2
  .line 129
    const/4 v1, 1
  :L1
  .line 133
    return v1
  :L2
  .line 127
    add-int/lit8 v0, v0, 1
    goto :L0
.end method

.method public isEnabled()Z
  .registers 2
  .prologue
  .line 143
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->mDrawable:Landroid/graphics/drawable/Drawable;
    if-eqz v0, :L1
    iget-boolean v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->mEnabled:Z
    if-eqz v0, :L1
    const/4 v0, 1
  :L0
    return v0
  :L1
    const/4 v0, 0
    goto :L0
.end method

.method public setAlpha(F)V
  .registers 2
  .prologue
  .line 200
    iput p1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->mAlpha:F
  .line 201
    return-void
.end method

.method public setDrawable(Landroid/content/res/Resources;I)V
  .registers 5
  .prologue
    const/4 v0, 0
  .line 87
    if-nez p2, :L2
    move-object v1, v0
  :L0
  .line 89
    if-eqz v1, :L1
    invoke-virtual { v1 }, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;
    move-result-object v0
  :L1
    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->mDrawable:Landroid/graphics/drawable/Drawable;
  .line 90
    invoke-direct { p0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->resizeDrawables()V
  .line 91
    sget-object v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->STATE_INACTIVE:[I
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->setState([I)V
  .line 92
    return-void
  :L2
  .line 87
    invoke-virtual { p1, p2 }, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;
    move-result-object v1
    goto :L0
.end method

.method public setEnabled(Z)V
  .registers 2
  .prologue
  .line 261
    iput-boolean p1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->mEnabled:Z
  .line 262
    return-void
.end method

.method public setPositionX(F)V
  .registers 2
  .prologue
  .line 224
    iput p1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->mPositionX:F
  .line 225
    return-void
.end method

.method public setPositionY(F)V
  .registers 2
  .prologue
  .line 228
    iput p1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->mPositionY:F
  .line 229
    return-void
.end method

.method public setScaleX(F)V
  .registers 2
  .prologue
  .line 192
    iput p1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->mScaleX:F
  .line 193
    return-void
.end method

.method public setScaleY(F)V
  .registers 2
  .prologue
  .line 196
    iput p1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->mScaleY:F
  .line 197
    return-void
.end method

.method public setState([I)V
  .registers 3
  .prologue
  .line 103
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->mDrawable:Landroid/graphics/drawable/Drawable;
    instance-of v0, v0, Landroid/graphics/drawable/StateListDrawable;
    if-eqz v0, :L0
  .line 104
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->mDrawable:Landroid/graphics/drawable/Drawable;
    check-cast v0, Landroid/graphics/drawable/StateListDrawable;
  .line 105
    invoke-virtual { v0, p1 }, Landroid/graphics/drawable/StateListDrawable;->setState([I)Z
  :L0
  .line 107
    return-void
.end method

.method public setX(F)V
  .registers 2
  .prologue
  .line 184
    iput p1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->mPositionX:F
  .line 185
    return-void
.end method

.method public setY(F)V
  .registers 2
  .prologue
  .line 188
    iput p1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/TargetDrawable40;->mPositionY:F
  .line 189
    return-void
.end method
