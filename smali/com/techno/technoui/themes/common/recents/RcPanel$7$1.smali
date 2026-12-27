.class public Lcom/techno/technoui/themes/common/recents/RcPanel$7$1;
.super Ljava/lang/Object;
.source "RcPanel.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/techno/technoui/themes/common/recents/RcPanel$7;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/techno/technoui/themes/common/recents/RcPanel$7;

.field final synthetic val$fb:Landroid/graphics/Bitmap;


# direct methods
.method constructor <init>(Lcom/techno/technoui/themes/common/recents/RcPanel$7;Landroid/graphics/Bitmap;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 358
    iput-object p1, p0, Lcom/techno/technoui/themes/common/recents/RcPanel$7$1;->this$0:Lcom/techno/technoui/themes/common/recents/RcPanel$7;

    iput-object p2, p0, Lcom/techno/technoui/themes/common/recents/RcPanel$7$1;->val$fb:Landroid/graphics/Bitmap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    .line 361
    iget-object v0, p0, Lcom/techno/technoui/themes/common/recents/RcPanel$7$1;->this$0:Lcom/techno/technoui/themes/common/recents/RcPanel$7;

    iget v0, v0, Lcom/techno/technoui/themes/common/recents/RcPanel$7;->val$g:I

    sget v1, Lcom/techno/technoui/themes/common/recents/RcPanel;->gen:I

    if-ne v0, v1, :cond_0

    sget-object v0, Lcom/techno/technoui/themes/common/recents/RcPanel;->bgView:Landroid/view/View;

    if-eqz v0, :cond_0

    .line 362
    sget-object v0, Lcom/techno/technoui/themes/common/recents/RcPanel;->bgView:Landroid/view/View;

    iget-object v1, p0, Lcom/techno/technoui/themes/common/recents/RcPanel$7$1;->val$fb:Landroid/graphics/Bitmap;

    sget-object v2, Lcom/techno/technoui/themes/common/recents/RcPanel;->bgGrad:Landroid/graphics/drawable/GradientDrawable;

    invoke-static {v1, v2}, Lcom/techno/technoui/themes/common/recents/RcPanel;->layers(Landroid/graphics/Bitmap;Landroid/graphics/drawable/GradientDrawable;)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 364
    :cond_0
    return-void
.end method
