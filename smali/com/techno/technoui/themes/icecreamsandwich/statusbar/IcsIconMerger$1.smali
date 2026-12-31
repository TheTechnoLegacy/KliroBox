.class public Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsIconMerger$1;
.super Ljava/lang/Object;
.source "IcsIconMerger.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsIconMerger;->checkOverflow(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsIconMerger;

.field final synthetic val$moreRequired:Z


# direct methods
.method constructor <init>(Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsIconMerger;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 50
    iput-object p1, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsIconMerger$1;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsIconMerger;

    iput-boolean p2, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsIconMerger$1;->val$moreRequired:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .prologue
    .line 52
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsIconMerger$1;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsIconMerger;

    invoke-static {v0}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsIconMerger;->access$000(Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsIconMerger;)Landroid/view/View;

    move-result-object v1

    iget-boolean v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsIconMerger$1;->val$moreRequired:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    :goto_0
    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 53
    return-void

    .line 52
    :cond_0
    const/16 v0, 0x8

    goto :goto_0
.end method
