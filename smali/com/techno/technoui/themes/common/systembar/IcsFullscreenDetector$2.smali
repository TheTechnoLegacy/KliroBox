.class public Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector$2;
.super Ljava/lang/Object;
.source "IcsFullscreenDetector.java"

# interfaces
.implements Landroid/view/View$OnApplyWindowInsetsListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;->startSensor()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;


# direct methods
.method constructor <init>(Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;)V
    .locals 0

    .prologue
    iput-object p1, p0, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector$2;->this$0:Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onApplyWindowInsets(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .locals 5

    .prologue
    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-static {}, Landroid/view/WindowInsets$Type;->statusBars()I

    move-result v0

    invoke-virtual {p2, v0}, Landroid/view/WindowInsets;->isVisible(I)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {}, Landroid/view/WindowInsets$Type;->statusBars()I

    move-result v0

    invoke-virtual {p2, v0}, Landroid/view/WindowInsets;->getInsets(I)Landroid/graphics/Insets;

    move-result-object v0

    iget v0, v0, Landroid/graphics/Insets;->top:I

    if-lez v0, :cond_3

    :cond_0
    move v0, v2

    :goto_0
    invoke-static {}, Landroid/view/WindowInsets$Type;->navigationBars()I

    move-result v3

    invoke-virtual {p2, v3}, Landroid/view/WindowInsets;->getInsets(I)Landroid/graphics/Insets;

    move-result-object v3

    invoke-static {}, Landroid/view/WindowInsets$Type;->navigationBars()I

    move-result v4

    invoke-virtual {p2, v4}, Landroid/view/WindowInsets;->isVisible(I)Z

    move-result v4

    if-nez v4, :cond_1

    iget v4, v3, Landroid/graphics/Insets;->bottom:I

    if-gtz v4, :cond_1

    iget v4, v3, Landroid/graphics/Insets;->left:I

    if-gtz v4, :cond_1

    iget v3, v3, Landroid/graphics/Insets;->right:I

    if-lez v3, :cond_2

    :cond_1
    move v1, v2

    :cond_2
    iget-object v2, p0, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector$2;->this$0:Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;

    invoke-virtual {v2, v0, v1}, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;->onSensorInsets(ZZ)V

    return-object p2

    :cond_3
    move v0, v1

    goto :goto_0
.end method
