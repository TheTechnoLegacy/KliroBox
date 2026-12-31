.class public Lcom/techno/technoui/themes/common/recents/RcPanel$7$4;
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

.field final synthetic val$msg:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/techno/technoui/themes/common/recents/RcPanel$7;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 402
    iput-object p1, p0, Lcom/techno/technoui/themes/common/recents/RcPanel$7$4;->this$0:Lcom/techno/technoui/themes/common/recents/RcPanel$7;

    iput-object p2, p0, Lcom/techno/technoui/themes/common/recents/RcPanel$7$4;->val$msg:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .prologue
    const/16 v3, 0x1f4

    .line 405
    sget-object v1, Lcom/techno/technoui/themes/common/recents/RcPanel;->svc:Landroid/accessibilityservice/AccessibilityService;

    iget-object v0, p0, Lcom/techno/technoui/themes/common/recents/RcPanel$7$4;->val$msg:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-le v0, v3, :cond_0

    iget-object v0, p0, Lcom/techno/technoui/themes/common/recents/RcPanel$7$4;->val$msg:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    :goto_0
    const/4 v2, 0x1

    invoke-static {v1, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    .line 406
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 407
    return-void

    .line 405
    :cond_0
    iget-object v0, p0, Lcom/techno/technoui/themes/common/recents/RcPanel$7$4;->val$msg:Ljava/lang/String;

    goto :goto_0
.end method
