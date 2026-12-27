.class public Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper$2;
.super Ljava/lang/Object;
.source "IcsSwipeHelper.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper;->dismissChild(Landroid/view/View;F)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper;

.field final synthetic val$animView:Landroid/view/View;

.field final synthetic val$canAnimViewBeDismissed:Z


# direct methods
.method constructor <init>(Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper;ZLandroid/view/View;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 148
    iput-object p1, p0, Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper$2;->this$0:Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper;

    iput-boolean p2, p0, Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper$2;->val$canAnimViewBeDismissed:Z

    iput-object p3, p0, Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper$2;->val$animView:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 3

    .prologue
    .line 150
    iget-boolean v0, p0, Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper$2;->val$canAnimViewBeDismissed:Z

    if-eqz v0, :cond_0

    .line 151
    iget-object v0, p0, Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper$2;->val$animView:Landroid/view/View;

    iget-object v1, p0, Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper$2;->this$0:Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper;

    iget-object v2, p0, Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper$2;->val$animView:Landroid/view/View;

    invoke-static {v1, v2}, Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper;->access$100(Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper;Landroid/view/View;)F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    .line 153
    :cond_0
    iget-object v0, p0, Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper$2;->val$animView:Landroid/view/View;

    invoke-static {v0}, Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper;->access$200(Landroid/view/View;)V

    .line 154
    return-void
.end method
