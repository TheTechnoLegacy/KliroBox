.class public final Lcom/techno/technoui/themes/jellybean/JbTheme$Fin;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final a:F

.field final tx:F

.field final ty:F

.field final v:Landroid/view/View;


# direct methods
.method public constructor <init>(Landroid/view/View;FFF)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/techno/technoui/themes/jellybean/JbTheme$Fin;->v:Landroid/view/View;

    iput p2, p0, Lcom/techno/technoui/themes/jellybean/JbTheme$Fin;->tx:F

    iput p3, p0, Lcom/techno/technoui/themes/jellybean/JbTheme$Fin;->ty:F

    iput p4, p0, Lcom/techno/technoui/themes/jellybean/JbTheme$Fin;->a:F

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    :try_start_0
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/JbTheme$Fin;->v:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewPropertyAnimator;->cancel()V

    iget v1, p0, Lcom/techno/technoui/themes/jellybean/JbTheme$Fin;->tx:F

    invoke-virtual {v0, v1}, Landroid/view/View;->setTranslationX(F)V

    iget v1, p0, Lcom/techno/technoui/themes/jellybean/JbTheme$Fin;->ty:F

    invoke-virtual {v0, v1}, Landroid/view/View;->setTranslationY(F)V

    iget v1, p0, Lcom/techno/technoui/themes/jellybean/JbTheme$Fin;->a:F

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    instance-of v3, v2, Landroid/view/WindowManager$LayoutParams;

    if-eqz v3, :cond_0

    check-cast v2, Landroid/view/WindowManager$LayoutParams;

    iput v1, v2, Landroid/view/WindowManager$LayoutParams;->alpha:F

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v3, "window"

    invoke-virtual {v1, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/WindowManager;

    invoke-interface {v1, v0, v2}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    return-void

    :catch_0
    move-exception v0

    return-void
.end method
