.class Lcom/techno/technoui/ics/IcsFullscreenDetector$3;
.super Ljava/lang/Object;
.source "IcsFullscreenDetector.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/techno/technoui/ics/IcsFullscreenDetector;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/techno/technoui/ics/IcsFullscreenDetector;


# direct methods
.method constructor <init>(Lcom/techno/technoui/ics/IcsFullscreenDetector;)V
    .locals 0

    iput-object p1, p0, Lcom/techno/technoui/ics/IcsFullscreenDetector$3;->this$0:Lcom/techno/technoui/ics/IcsFullscreenDetector;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    iget-object v0, p0, Lcom/techno/technoui/ics/IcsFullscreenDetector$3;->this$0:Lcom/techno/technoui/ics/IcsFullscreenDetector;

    invoke-virtual {v0}, Lcom/techno/technoui/ics/IcsFullscreenDetector;->evaluateOnce()V

    return-void
.end method
