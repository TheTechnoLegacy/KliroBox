.class public final Lcom/techno/technoui/themes/keylimepie/notification/KkFlip;
.super Ljava/lang/Object;
.source "KkFlip.java"


# static fields
.field private static anims:[Landroid/animation/Animator;

.field private static n:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const/4 v0, 0x5

    new-array v0, v0, [Landroid/animation/Animator;

    sput-object v0, Lcom/techno/technoui/themes/keylimepie/notification/KkFlip;->anims:[Landroid/animation/Animator;

    const/4 v0, 0x0

    sput v0, Lcom/techno/technoui/themes/keylimepie/notification/KkFlip;->n:I

    return-void
.end method

.method static al(Landroid/view/View;F)Landroid/animation/Animator;
    .locals 3

    const/4 v0, 0x1

    new-array v0, v0, [F

    const/4 v1, 0x0

    aput p1, v0, v1

    const-string v1, "alpha"

    invoke-static {p0, v1, v0}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    return-object v0
.end method

.method static cancelAll()V
    .locals 4

    sget-object v0, Lcom/techno/technoui/themes/keylimepie/notification/KkFlip;->anims:[Landroid/animation/Animator;

    const/4 v1, 0x0

    :goto_0
    const/4 v2, 0x5

    if-ge v1, v2, :cond_1

    aget-object v2, v0, v1

    const/4 v3, 0x0

    aput-object v3, v0, v1

    if-eqz v2, :cond_0

    invoke-virtual {v2}, Landroid/animation/Animator;->cancel()V

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    sput v0, Lcom/techno/technoui/themes/keylimepie/notification/KkFlip;->n:I

    return-void
.end method

.method static go(Landroid/animation/Animator;Landroid/animation/TimeInterpolator;II)V
    .locals 4

    if-eqz p1, :cond_0

    invoke-virtual {p0, p1}, Landroid/animation/Animator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    :cond_0
    int-to-long v0, p2

    invoke-virtual {p0, v0, v1}, Landroid/animation/Animator;->setDuration(J)Landroid/animation/Animator;

    if-eqz p3, :cond_1

    int-to-long v0, p3

    invoke-virtual {p0, v0, v1}, Landroid/animation/Animator;->setStartDelay(J)V

    :cond_1
    sget-object v0, Lcom/techno/technoui/themes/keylimepie/notification/KkFlip;->anims:[Landroid/animation/Animator;

    sget v1, Lcom/techno/technoui/themes/keylimepie/notification/KkFlip;->n:I

    const/4 v2, 0x5

    if-ge v1, v2, :cond_2

    aput-object p0, v0, v1

    add-int/lit8 v1, v1, 0x1

    sput v1, Lcom/techno/technoui/themes/keylimepie/notification/KkFlip;->n:I

    :cond_2
    invoke-virtual {p0}, Landroid/animation/Animator;->start()V

    return-void
.end method

.method public static immediate(Landroid/view/View;Landroid/view/View;Landroid/view/View;Landroid/view/View;Landroid/view/View;)V
    .locals 2

    invoke-static {}, Lcom/techno/technoui/themes/keylimepie/notification/KkFlip;->cancelAll()V

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p1, v0}, Landroid/view/View;->setScaleX(F)V

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    const/16 v1, 0x8

    invoke-virtual {p2, v1}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {p0, v1}, Landroid/view/View;->setVisibility(I)V

    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Landroid/view/View;->setScaleX(F)V

    invoke-virtual {p3, v1}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {p3, v0}, Landroid/view/View;->setAlpha(F)V

    const/16 v1, 0x8

    invoke-virtual {p4, v1}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method public static reset(Landroid/view/View;Landroid/view/View;Landroid/view/View;Landroid/view/View;)V
    .locals 2

    invoke-static {}, Lcom/techno/technoui/themes/keylimepie/notification/KkFlip;->cancelAll()V

    const/high16 v0, 0x3f800000    # 1.0f

    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {p0, v0}, Landroid/view/View;->setScaleX(F)V

    const/16 v1, 0x8

    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setScaleX(F)V

    invoke-virtual {p3, v1}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {p3, v0}, Landroid/view/View;->setAlpha(F)V

    const/4 v1, 0x0

    invoke-virtual {p2, v1}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {p2, v0}, Landroid/view/View;->setAlpha(F)V

    return-void
.end method

.method static sx(Landroid/view/View;FF)Landroid/animation/Animator;
    .locals 4

    const/4 v0, 0x2

    new-array v0, v0, [F

    const/4 v1, 0x0

    aput p1, v0, v1

    const/4 v1, 0x1

    aput p2, v0, v1

    const-string v1, "scaleX"

    invoke-static {p0, v1, v0}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    return-object v0
.end method

.method public static toNotifs(Landroid/view/View;Landroid/view/View;Landroid/view/View;Landroid/view/View;Landroid/view/View;Z)V
    .locals 6

    invoke-static {}, Lcom/techno/technoui/themes/keylimepie/notification/KkFlip;->cancelAll()V

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {p0, v0, v1}, Lcom/techno/technoui/themes/keylimepie/notification/KkFlip;->sx(Landroid/view/View;FF)Landroid/animation/Animator;

    move-result-object v2

    new-instance v3, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v3}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    const/16 v4, 0xe1

    const/16 v5, 0x7d

    invoke-static {v2, v3, v4, v5}, Lcom/techno/technoui/themes/keylimepie/notification/KkFlip;->go(Landroid/animation/Animator;Landroid/animation/TimeInterpolator;II)V

    const/high16 v0, 0x3f800000    # 1.0f

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Lcom/techno/technoui/themes/keylimepie/notification/KkFlip;->sx(Landroid/view/View;FF)Landroid/animation/Animator;

    move-result-object v2

    const/4 v3, 0x4

    invoke-static {v2, p1, v3}, Lcom/techno/technoui/themes/keylimepie/notification/KkFlip;->vw(Landroid/animation/Animator;Landroid/view/View;I)V

    new-instance v3, Landroid/view/animation/AccelerateInterpolator;

    invoke-direct {v3}, Landroid/view/animation/AccelerateInterpolator;-><init>()V

    const/16 v4, 0x7d

    const/4 v5, 0x0

    invoke-static {v2, v3, v4, v5}, Lcom/techno/technoui/themes/keylimepie/notification/KkFlip;->go(Landroid/animation/Animator;Landroid/animation/TimeInterpolator;II)V

    const/4 v0, 0x0

    invoke-static {p3, v0}, Lcom/techno/technoui/themes/keylimepie/notification/KkFlip;->al(Landroid/view/View;F)Landroid/animation/Animator;

    move-result-object v2

    const/4 v3, 0x4

    invoke-static {v2, p3, v3}, Lcom/techno/technoui/themes/keylimepie/notification/KkFlip;->vw(Landroid/animation/Animator;Landroid/view/View;I)V

    const/4 v3, 0x0

    const/16 v4, 0x15e

    invoke-static {v2, v3, v4, v5}, Lcom/techno/technoui/themes/keylimepie/notification/KkFlip;->go(Landroid/animation/Animator;Landroid/animation/TimeInterpolator;II)V

    const/4 v0, 0x0

    invoke-virtual {p2, v0}, Landroid/view/View;->setVisibility(I)V

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {p2, v0}, Lcom/techno/technoui/themes/keylimepie/notification/KkFlip;->al(Landroid/view/View;F)Landroid/animation/Animator;

    move-result-object v2

    const/4 v3, 0x0

    invoke-static {v2, v3, v4, v5}, Lcom/techno/technoui/themes/keylimepie/notification/KkFlip;->go(Landroid/animation/Animator;Landroid/animation/TimeInterpolator;II)V

    const/4 v0, 0x0

    invoke-virtual {p4, v0}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {p4, v0}, Landroid/view/View;->setAlpha(F)V

    invoke-virtual {p4, p5}, Landroid/view/View;->setEnabled(Z)V

    if-eqz p5, :cond_0

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {p4, v0}, Lcom/techno/technoui/themes/keylimepie/notification/KkFlip;->al(Landroid/view/View;F)Landroid/animation/Animator;

    move-result-object v2

    const/16 v4, 0xfa

    invoke-static {v2, v3, v4, v5}, Lcom/techno/technoui/themes/keylimepie/notification/KkFlip;->go(Landroid/animation/Animator;Landroid/animation/TimeInterpolator;II)V

    :cond_0
    return-void
.end method

.method public static toSettings(Landroid/view/View;Landroid/view/View;Landroid/view/View;Landroid/view/View;Landroid/view/View;)V
    .locals 6

    invoke-static {}, Lcom/techno/technoui/themes/keylimepie/notification/KkFlip;->cancelAll()V

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setScaleX(F)V

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {p1, v0, v1}, Lcom/techno/technoui/themes/keylimepie/notification/KkFlip;->sx(Landroid/view/View;FF)Landroid/animation/Animator;

    move-result-object v2

    new-instance v3, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v3}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    const/16 v4, 0xe1

    const/16 v5, 0x7d

    invoke-static {v2, v3, v4, v5}, Lcom/techno/technoui/themes/keylimepie/notification/KkFlip;->go(Landroid/animation/Animator;Landroid/animation/TimeInterpolator;II)V

    const/high16 v0, 0x3f800000    # 1.0f

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lcom/techno/technoui/themes/keylimepie/notification/KkFlip;->sx(Landroid/view/View;FF)Landroid/animation/Animator;

    move-result-object v2

    const/4 v3, 0x4

    invoke-static {v2, p0, v3}, Lcom/techno/technoui/themes/keylimepie/notification/KkFlip;->vw(Landroid/animation/Animator;Landroid/view/View;I)V

    new-instance v3, Landroid/view/animation/AccelerateInterpolator;

    invoke-direct {v3}, Landroid/view/animation/AccelerateInterpolator;-><init>()V

    const/16 v4, 0x7d

    const/4 v5, 0x0

    invoke-static {v2, v3, v4, v5}, Lcom/techno/technoui/themes/keylimepie/notification/KkFlip;->go(Landroid/animation/Animator;Landroid/animation/TimeInterpolator;II)V

    const/4 v0, 0x0

    invoke-static {p2, v0}, Lcom/techno/technoui/themes/keylimepie/notification/KkFlip;->al(Landroid/view/View;F)Landroid/animation/Animator;

    move-result-object v2

    const/4 v3, 0x4

    invoke-static {v2, p0, v3}, Lcom/techno/technoui/themes/keylimepie/notification/KkFlip;->vw(Landroid/animation/Animator;Landroid/view/View;I)V

    const/4 v3, 0x0

    const/16 v4, 0x15e

    const/4 v5, 0x0

    invoke-static {v2, v3, v4, v5}, Lcom/techno/technoui/themes/keylimepie/notification/KkFlip;->go(Landroid/animation/Animator;Landroid/animation/TimeInterpolator;II)V

    const/4 v0, 0x0

    invoke-virtual {p3, v0}, Landroid/view/View;->setVisibility(I)V

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {p3, v0}, Lcom/techno/technoui/themes/keylimepie/notification/KkFlip;->al(Landroid/view/View;F)Landroid/animation/Animator;

    move-result-object v2

    const/4 v3, 0x0

    invoke-static {v2, v3, v4, v5}, Lcom/techno/technoui/themes/keylimepie/notification/KkFlip;->go(Landroid/animation/Animator;Landroid/animation/TimeInterpolator;II)V

    const/4 v0, 0x0

    invoke-static {p4, v0}, Lcom/techno/technoui/themes/keylimepie/notification/KkFlip;->al(Landroid/view/View;F)Landroid/animation/Animator;

    move-result-object v2

    const/4 v3, 0x4

    invoke-static {v2, p4, v3}, Lcom/techno/technoui/themes/keylimepie/notification/KkFlip;->vw(Landroid/animation/Animator;Landroid/view/View;I)V

    const/4 v3, 0x0

    invoke-static {v2, v3, v4, v5}, Lcom/techno/technoui/themes/keylimepie/notification/KkFlip;->go(Landroid/animation/Animator;Landroid/animation/TimeInterpolator;II)V

    return-void
.end method

.method static vw(Landroid/animation/Animator;Landroid/view/View;I)V
    .locals 1

    new-instance v0, Lcom/techno/technoui/themes/keylimepie/notification/KkFlipVis;

    invoke-direct {v0, p1, p2}, Lcom/techno/technoui/themes/keylimepie/notification/KkFlipVis;-><init>(Landroid/view/View;I)V

    invoke-virtual {p0, v0}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    return-void
.end method
