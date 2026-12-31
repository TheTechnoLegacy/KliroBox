.class public Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector$1;
.super Ljava/lang/Object;
.source "IcsFullscreenDetector.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;

.field final synthetic val$force:Z


# direct methods
.method constructor <init>(Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;Z)V
    .locals 0

    .prologue
    iput-object p1, p0, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector$1;->this$0:Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;

    iput-boolean p2, p0, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector$1;->val$force:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .prologue
    iget-object v0, p0, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector$1;->this$0:Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;

    iget-boolean v1, p0, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector$1;->val$force:Z

    invoke-virtual {v0, v1}, Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector;->update(Z)V

    return-void
.end method
