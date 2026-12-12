.class Lcom/techno/technoui/kk/KkTheme$1;
.super Ljava/lang/Object;
.source "JbTheme.java"

# interfaces
.implements Lcom/techno/technoui/ics/IcsFullscreenDetector$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/techno/technoui/kk/KkTheme;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/techno/technoui/kk/KkTheme;


# direct methods
.method constructor <init>(Lcom/techno/technoui/kk/KkTheme;)V
    .locals 0

    .prologue
    .line 36
    iput-object p1, p0, Lcom/techno/technoui/kk/KkTheme$1;->this$0:Lcom/techno/technoui/kk/KkTheme;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSystemBarsChanged(ZZ)V
    .locals 1

    .prologue
    .line 38
    iget-object v0, p0, Lcom/techno/technoui/kk/KkTheme$1;->this$0:Lcom/techno/technoui/kk/KkTheme;

    invoke-static {v0, p1}, Lcom/techno/technoui/kk/KkTheme;->access$002(Lcom/techno/technoui/kk/KkTheme;Z)Z

    .line 39
    iget-object v0, p0, Lcom/techno/technoui/kk/KkTheme$1;->this$0:Lcom/techno/technoui/kk/KkTheme;

    invoke-static {v0, p2}, Lcom/techno/technoui/kk/KkTheme;->access$102(Lcom/techno/technoui/kk/KkTheme;Z)Z

    .line 40
    iget-object v0, p0, Lcom/techno/technoui/kk/KkTheme$1;->this$0:Lcom/techno/technoui/kk/KkTheme;

    invoke-static {v0}, Lcom/techno/technoui/kk/KkTheme;->access$200(Lcom/techno/technoui/kk/KkTheme;)V

    .line 41
    return-void
.end method
