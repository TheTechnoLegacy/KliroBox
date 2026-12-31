.class public Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper$1;
.super Landroid/animation/AnimatorListenerAdapter;
.source "IcsSwipeHelper.java"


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

.field final synthetic val$view:Landroid/view/View;


# direct methods
.method constructor <init>(Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper;Landroid/view/View;Landroid/view/View;)V
    .locals 0

    .prologue
    .line 142
    iput-object p1, p0, Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper$1;->this$0:Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper;

    iput-object p2, p0, Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper$1;->val$view:Landroid/view/View;

    iput-object p3, p0, Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper$1;->val$animView:Landroid/view/View;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 3

    .prologue
    .line 144
    iget-object v0, p0, Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper$1;->this$0:Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper;

    invoke-static {v0}, Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper;->access$000(Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper;)Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper$Callback;

    move-result-object v0

    iget-object v1, p0, Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper$1;->val$view:Landroid/view/View;

    invoke-interface {v0, v1}, Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper$Callback;->onChildDismissed(Landroid/view/View;)V

    .line 145
    iget-object v0, p0, Lcom/techno/technoui/themes/common/notification/IcsSwipeHelper$1;->val$animView:Landroid/view/View;

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/View;->setLayerType(ILandroid/graphics/Paint;)V

    .line 146
    return-void
.end method
