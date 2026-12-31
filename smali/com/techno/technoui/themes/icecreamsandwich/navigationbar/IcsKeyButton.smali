.class public Lcom/techno/technoui/themes/icecreamsandwich/navigationbar/IcsKeyButton;
.super Landroid/widget/ImageView;
.source "IcsKeyButton.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/techno/technoui/themes/icecreamsandwich/navigationbar/IcsKeyButton$Interceptor;
    }
.end annotation


# static fields
.field private static final BUTTON_QUIESCENT_ALPHA:F = 0.6f

.field private static final GLOW_MAX_SCALE_FACTOR:F = 1.8f


# instance fields
.field private final action:I

.field private drawingAlpha:F

.field private final glow:Landroid/graphics/drawable/Drawable;

.field private glowAlpha:F

.field private glowScale:F

.field private interceptor:Lcom/techno/technoui/themes/icecreamsandwich/navigationbar/IcsKeyButton$Interceptor;

.field private pressedAnim:Landroid/animation/AnimatorSet;

.field private final rect:Landroid/graphics/RectF;

.field private final service:Landroid/accessibilityservice/AccessibilityService;


# direct methods
.method public constructor <init>(Landroid/accessibilityservice/AccessibilityService;III)V
    .locals 1

    .prologue
    .line 37
    invoke-direct {p0, p1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 21
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/navigationbar/IcsKeyButton;->rect:Landroid/graphics/RectF;

    .line 22
    const/4 v0, 0x0

    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/navigationbar/IcsKeyButton;->glowAlpha:F

    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/navigationbar/IcsKeyButton;->glowScale:F

    const v0, 0x3f19999a    # 0.6f

    iput v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/navigationbar/IcsKeyButton;->drawingAlpha:F

    .line 38
    iput-object p1, p0, Lcom/techno/technoui/themes/icecreamsandwich/navigationbar/IcsKeyButton;->service:Landroid/accessibilityservice/AccessibilityService;

    .line 39
    iput p4, p0, Lcom/techno/technoui/themes/icecreamsandwich/navigationbar/IcsKeyButton;->action:I

    .line 40
    invoke-virtual {p1}, Landroid/accessibilityservice/AccessibilityService;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p3}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/navigationbar/IcsKeyButton;->glow:Landroid/graphics/drawable/Drawable;

    .line 41
    invoke-virtual {p0, p2}, Lcom/techno/technoui/themes/icecreamsandwich/navigationbar/IcsKeyButton;->setImageResource(I)V

    .line 42
    sget-object v0, Landroid/widget/ImageView$ScaleType;->CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {p0, v0}, Lcom/techno/technoui/themes/icecreamsandwich/navigationbar/IcsKeyButton;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 43
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/techno/technoui/themes/icecreamsandwich/navigationbar/IcsKeyButton;->setClickable(Z)V

    .line 44
    return-void
.end method

.method private invalidateWithParent()V
    .locals 1

    .prologue
    .line 74
    invoke-virtual {p0}, Lcom/techno/technoui/themes/icecreamsandwich/navigationbar/IcsKeyButton;->invalidate()V

    .line 75
    invoke-virtual {p0}, Lcom/techno/technoui/themes/icecreamsandwich/navigationbar/IcsKeyButton;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    .line 76
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/view/View;->invalidate()V

    .line 77
    :cond_0
    return-void
.end method


# virtual methods
.method public getDrawingAlpha()F
    .locals 1

    .prologue
    .line 71
    iget v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/navigationbar/IcsKeyButton;->drawingAlpha:F

    return v0
.end method

.method public getGlowAlpha()F
    .locals 1

    .prologue
    .line 67
    iget v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/navigationbar/IcsKeyButton;->glowAlpha:F

    return v0
.end method

.method public getGlowScale()F
    .locals 1

    .prologue
    .line 69
    iget v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/navigationbar/IcsKeyButton;->glowScale:F

    return v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 9

    .prologue
    const/4 v8, 0x0

    const/high16 v7, 0x437f0000    # 255.0f

    const/high16 v6, 0x3f000000    # 0.5f

    .line 48
    invoke-virtual {p0}, Lcom/techno/technoui/themes/icecreamsandwich/navigationbar/IcsKeyButton;->getWidth()I

    move-result v0

    .line 49
    invoke-virtual {p0}, Lcom/techno/technoui/themes/icecreamsandwich/navigationbar/IcsKeyButton;->getHeight()I

    move-result v1

    .line 51
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 52
    iget v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/navigationbar/IcsKeyButton;->glowScale:F

    iget v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/navigationbar/IcsKeyButton;->glowScale:F

    int-to-float v4, v0

    mul-float/2addr v4, v6

    int-to-float v5, v1

    mul-float/2addr v5, v6

    invoke-virtual {p1, v2, v3, v4, v5}, Landroid/graphics/Canvas;->scale(FFFF)V

    .line 53
    iget-object v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/navigationbar/IcsKeyButton;->glow:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p0, v2, v0, v1}, Lcom/techno/technoui/themes/icecreamsandwich/navigationbar/IcsKeyButton;->setGlowBounds(Landroid/graphics/drawable/Drawable;II)V

    .line 54
    iget-object v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/navigationbar/IcsKeyButton;->glow:Landroid/graphics/drawable/Drawable;

    iget v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/navigationbar/IcsKeyButton;->glowAlpha:F

    mul-float/2addr v3, v7

    float-to-int v3, v3

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    .line 55
    iget-object v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/navigationbar/IcsKeyButton;->glow:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v2, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 56
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 58
    iget-object v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/navigationbar/IcsKeyButton;->rect:Landroid/graphics/RectF;

    int-to-float v0, v0

    iput v0, v2, Landroid/graphics/RectF;->right:F

    .line 59
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/navigationbar/IcsKeyButton;->rect:Landroid/graphics/RectF;

    int-to-float v1, v1

    iput v1, v0, Landroid/graphics/RectF;->bottom:F

    .line 60
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/navigationbar/IcsKeyButton;->rect:Landroid/graphics/RectF;

    iget v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/navigationbar/IcsKeyButton;->drawingAlpha:F

    mul-float/2addr v1, v7

    float-to-int v1, v1

    const/16 v2, 0x1f

    invoke-virtual {p1, v0, v1, v2}, Landroid/graphics/Canvas;->saveLayerAlpha(Landroid/graphics/RectF;II)I

    .line 61
    invoke-super {p0, p1}, Landroid/widget/ImageView;->onDraw(Landroid/graphics/Canvas;)V

    .line 62
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 63
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 5

    .prologue
    const/4 v4, 0x0

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 105
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v2

    packed-switch v2, :pswitch_data_0

    .line 125
    invoke-super {p0, p1}, Landroid/widget/ImageView;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v1

    :cond_0
    :goto_0
    return v1

    .line 107
    :pswitch_0
    invoke-virtual {p0, v1}, Lcom/techno/technoui/themes/icecreamsandwich/navigationbar/IcsKeyButton;->setPressed(Z)V

    .line 108
    invoke-virtual {p0, v1}, Lcom/techno/technoui/themes/icecreamsandwich/navigationbar/IcsKeyButton;->performHapticFeedback(I)Z

    goto :goto_0

    .line 111
    :pswitch_1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    cmpl-float v2, v2, v4

    if-ltz v2, :cond_1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    invoke-virtual {p0}, Lcom/techno/technoui/themes/icecreamsandwich/navigationbar/IcsKeyButton;->getWidth()I

    move-result v3

    int-to-float v3, v3

    cmpg-float v2, v2, v3

    if-gtz v2, :cond_1

    .line 112
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    cmpl-float v2, v2, v4

    if-ltz v2, :cond_1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    invoke-virtual {p0}, Lcom/techno/technoui/themes/icecreamsandwich/navigationbar/IcsKeyButton;->getHeight()I

    move-result v3

    int-to-float v3, v3

    cmpg-float v2, v2, v3

    if-gtz v2, :cond_1

    move v0, v1

    .line 111
    :cond_1
    invoke-virtual {p0, v0}, Lcom/techno/technoui/themes/icecreamsandwich/navigationbar/IcsKeyButton;->setPressed(Z)V

    goto :goto_0

    .line 115
    :pswitch_2
    invoke-virtual {p0}, Lcom/techno/technoui/themes/icecreamsandwich/navigationbar/IcsKeyButton;->isPressed()Z

    move-result v2

    .line 116
    invoke-virtual {p0, v0}, Lcom/techno/technoui/themes/icecreamsandwich/navigationbar/IcsKeyButton;->setPressed(Z)V

    .line 117
    if-eqz v2, :cond_0

    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/navigationbar/IcsKeyButton;->interceptor:Lcom/techno/technoui/themes/icecreamsandwich/navigationbar/IcsKeyButton$Interceptor;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/navigationbar/IcsKeyButton;->interceptor:Lcom/techno/technoui/themes/icecreamsandwich/navigationbar/IcsKeyButton$Interceptor;

    iget v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/navigationbar/IcsKeyButton;->action:I

    invoke-interface {v0, v2}, Lcom/techno/technoui/themes/icecreamsandwich/navigationbar/IcsKeyButton$Interceptor;->onKeyAction(I)Z

    move-result v0

    if-nez v0, :cond_0

    .line 118
    :cond_2
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/navigationbar/IcsKeyButton;->service:Landroid/accessibilityservice/AccessibilityService;

    iget v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/navigationbar/IcsKeyButton;->action:I

    invoke-static {v0, v2}, Lcom/techno/technoui/themes/common/recents/Rc;->perform(Landroid/accessibilityservice/AccessibilityService;I)Z

    goto :goto_0

    .line 122
    :pswitch_3
    invoke-virtual {p0, v0}, Lcom/techno/technoui/themes/icecreamsandwich/navigationbar/IcsKeyButton;->setPressed(Z)V

    goto :goto_0

    .line 105
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_2
        :pswitch_1
        :pswitch_3
    .end packed-switch
.end method

.method public setDrawingAlpha(F)V
    .locals 0

    .prologue
    .line 70
    iput p1, p0, Lcom/techno/technoui/themes/icecreamsandwich/navigationbar/IcsKeyButton;->drawingAlpha:F

    invoke-virtual {p0}, Lcom/techno/technoui/themes/icecreamsandwich/navigationbar/IcsKeyButton;->invalidate()V

    return-void
.end method

.method public setGlowAlpha(F)V
    .locals 0

    .prologue
    .line 66
    iput p1, p0, Lcom/techno/technoui/themes/icecreamsandwich/navigationbar/IcsKeyButton;->glowAlpha:F

    invoke-direct {p0}, Lcom/techno/technoui/themes/icecreamsandwich/navigationbar/IcsKeyButton;->invalidateWithParent()V

    return-void
.end method

.method setGlowBounds(Landroid/graphics/drawable/Drawable;II)V
    .locals 6

    invoke-virtual {p0}, Lcom/techno/technoui/themes/icecreamsandwich/navigationbar/IcsKeyButton;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/techno/technoui/themes/icecreamsandwich/navigationbar/IcsNavigationBar;->isTab(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    invoke-virtual {p1, v0, v0, p2, p3}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    return-void

    :cond_0
    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v0

    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v1

    if-lez v1, :cond_1

    if-lez v0, :cond_1

    int-to-float v0, v0

    int-to-float v1, v1

    div-float/2addr v0, v1

    int-to-float v1, p3

    mul-float/2addr v0, v1

    float-to-int v0, v0

    sub-int v1, v0, p2

    div-int/lit8 v1, v1, 0x2

    neg-int v2, v1

    sub-int v3, v0, v1

    const/4 v4, 0x0

    invoke-virtual {p1, v2, v4, v3, p3}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    return-void

    :cond_1
    const/4 v0, 0x0

    invoke-virtual {p1, v0, v0, p2, p3}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    return-void
.end method

.method public setGlowScale(F)V
    .locals 0

    .prologue
    .line 68
    iput p1, p0, Lcom/techno/technoui/themes/icecreamsandwich/navigationbar/IcsKeyButton;->glowScale:F

    invoke-direct {p0}, Lcom/techno/technoui/themes/icecreamsandwich/navigationbar/IcsKeyButton;->invalidateWithParent()V

    return-void
.end method

.method public setInterceptor(Lcom/techno/technoui/themes/icecreamsandwich/navigationbar/IcsKeyButton$Interceptor;)V
    .locals 0

    .prologue
    .line 33
    iput-object p1, p0, Lcom/techno/technoui/themes/icecreamsandwich/navigationbar/IcsKeyButton;->interceptor:Lcom/techno/technoui/themes/icecreamsandwich/navigationbar/IcsKeyButton$Interceptor;

    .line 34
    return-void
.end method

.method public setPressed(Z)V
    .locals 9

    .prologue
    const v4, 0x3fe66666    # 1.8f

    const/high16 v8, 0x3f800000    # 1.0f

    const v7, 0x3f19999a    # 0.6f

    const/4 v6, 0x1

    const/4 v5, 0x0

    .line 81
    invoke-virtual {p0}, Lcom/techno/technoui/themes/icecreamsandwich/navigationbar/IcsKeyButton;->isPressed()Z

    move-result v0

    if-eq p1, v0, :cond_3

    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/navigationbar/IcsKeyButton;->pressedAnim:Landroid/animation/AnimatorSet;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/animation/AnimatorSet;->cancel()V

    .line 82
    :cond_0
    new-instance v0, Landroid/animation/AnimatorSet;

    invoke-direct {v0}, Landroid/animation/AnimatorSet;-><init>()V

    iput-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/navigationbar/IcsKeyButton;->pressedAnim:Landroid/animation/AnimatorSet;

    .line 83
    if-eqz p1, :cond_4

    .line 84
    iget v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/navigationbar/IcsKeyButton;->glowScale:F

    cmpg-float v1, v1, v4

    if-gez v1, :cond_1

    iput v4, p0, Lcom/techno/technoui/themes/icecreamsandwich/navigationbar/IcsKeyButton;->glowScale:F

    .line 85
    :cond_1
    iget v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/navigationbar/IcsKeyButton;->glowAlpha:F

    cmpg-float v1, v1, v7

    if-gez v1, :cond_2

    iput v7, p0, Lcom/techno/technoui/themes/icecreamsandwich/navigationbar/IcsKeyButton;->glowAlpha:F

    .line 86
    :cond_2
    invoke-virtual {p0, v8}, Lcom/techno/technoui/themes/icecreamsandwich/navigationbar/IcsKeyButton;->setDrawingAlpha(F)V

    .line 87
    const/4 v1, 0x2

    new-array v1, v1, [Landroid/animation/Animator;

    const-string v2, "glowAlpha"

    new-array v3, v6, [F

    aput v8, v3, v5

    .line 88
    invoke-static {p0, v2, v3}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v2

    aput-object v2, v1, v5

    const-string v2, "glowScale"

    new-array v3, v6, [F

    aput v4, v3, v5

    .line 89
    invoke-static {p0, v2, v3}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v2

    aput-object v2, v1, v6

    .line 87
    invoke-virtual {v0, v1}, Landroid/animation/AnimatorSet;->playTogether([Landroid/animation/Animator;)V

    .line 90
    const-wide/16 v2, 0x32

    invoke-virtual {v0, v2, v3}, Landroid/animation/AnimatorSet;->setDuration(J)Landroid/animation/AnimatorSet;

    .line 98
    :goto_0
    invoke-virtual {v0}, Landroid/animation/AnimatorSet;->start()V

    .line 100
    :cond_3
    invoke-super {p0, p1}, Landroid/widget/ImageView;->setPressed(Z)V

    .line 101
    return-void

    .line 92
    :cond_4
    const/4 v1, 0x3

    new-array v1, v1, [Landroid/animation/Animator;

    const-string v2, "glowAlpha"

    new-array v3, v6, [F

    const/4 v4, 0x0

    aput v4, v3, v5

    .line 93
    invoke-static {p0, v2, v3}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v2

    aput-object v2, v1, v5

    const-string v2, "glowScale"

    new-array v3, v6, [F

    aput v8, v3, v5

    .line 94
    invoke-static {p0, v2, v3}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v2

    aput-object v2, v1, v6

    const/4 v2, 0x2

    const-string v3, "drawingAlpha"

    new-array v4, v6, [F

    aput v7, v4, v5

    .line 95
    invoke-static {p0, v3, v4}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v3

    aput-object v3, v1, v2

    .line 92
    invoke-virtual {v0, v1}, Landroid/animation/AnimatorSet;->playTogether([Landroid/animation/Animator;)V

    .line 96
    const-wide/16 v2, 0x1f4

    invoke-virtual {v0, v2, v3}, Landroid/animation/AnimatorSet;->setDuration(J)Landroid/animation/AnimatorSet;

    goto :goto_0
.end method
