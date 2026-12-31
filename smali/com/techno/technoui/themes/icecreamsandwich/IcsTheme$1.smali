.class public Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme$1;
.super Ljava/lang/Object;
.source "IcsTheme.java"

# interfaces
.implements Lcom/techno/technoui/themes/common/systembar/IcsFullscreenDetector$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;


# direct methods
.method constructor <init>(Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;)V
    .locals 0

    .prologue
    .line 36
    iput-object p1, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme$1;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSystemBarsChanged(ZZ)V
    .locals 1

    .prologue
    .line 38
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme$1;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;

    invoke-static {v0, p1}, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->access$002(Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;Z)Z

    .line 39
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme$1;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;

    invoke-static {v0, p2}, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->access$102(Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;Z)Z

    .line 40
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme$1;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;

    invoke-static {v0}, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->access$200(Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;)V

    .line 41
    return-void
.end method
