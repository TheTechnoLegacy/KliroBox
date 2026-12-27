.class public Lcom/techno/technoui/themes/common/recents/RcPanel$7$3;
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

.field final synthetic val$b:Landroid/graphics/Bitmap;

.field final synthetic val$it:Lcom/techno/technoui/themes/common/recents/RcItem;


# direct methods
.method constructor <init>(Lcom/techno/technoui/themes/common/recents/RcPanel$7;Lcom/techno/technoui/themes/common/recents/RcItem;Landroid/graphics/Bitmap;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 389
    iput-object p1, p0, Lcom/techno/technoui/themes/common/recents/RcPanel$7$3;->this$0:Lcom/techno/technoui/themes/common/recents/RcPanel$7;

    iput-object p2, p0, Lcom/techno/technoui/themes/common/recents/RcPanel$7$3;->val$it:Lcom/techno/technoui/themes/common/recents/RcItem;

    iput-object p3, p0, Lcom/techno/technoui/themes/common/recents/RcPanel$7$3;->val$b:Landroid/graphics/Bitmap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .prologue
    .line 392
    iget-object v0, p0, Lcom/techno/technoui/themes/common/recents/RcPanel$7$3;->this$0:Lcom/techno/technoui/themes/common/recents/RcPanel$7;

    iget v0, v0, Lcom/techno/technoui/themes/common/recents/RcPanel$7;->val$g:I

    sget v1, Lcom/techno/technoui/themes/common/recents/RcPanel;->gen:I

    if-ne v0, v1, :cond_0

    .line 393
    sget-object v0, Lcom/techno/technoui/themes/common/recents/RcPanel;->thumbViews:Ljava/util/HashMap;

    iget-object v1, p0, Lcom/techno/technoui/themes/common/recents/RcPanel$7$3;->val$it:Lcom/techno/technoui/themes/common/recents/RcItem;

    iget-object v1, v1, Lcom/techno/technoui/themes/common/recents/RcItem;->pkg:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/techno/technoui/themes/common/recents/RcPanel$7$3;->val$b:Landroid/graphics/Bitmap;

    invoke-static {v0, v1}, Lcom/techno/technoui/themes/common/recents/RcPanel;->setThumb(Landroid/widget/ImageView;Landroid/graphics/Bitmap;)V

    .line 395
    :cond_0
    return-void
.end method
