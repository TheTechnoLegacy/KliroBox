.class public Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster$3;
.super Landroid/content/BroadcastReceiver;
.source "IcsSignalCluster.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;


# direct methods
.method constructor <init>(Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;)V
    .locals 0

    .prologue
    .line 334
    iput-object p1, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster$3;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 3

    .prologue
    .line 337
    const-string v0, "android.intent.action.AIRPLANE_MODE"

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 338
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster$3;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;

    const-string v1, "state"

    const/4 v2, 0x0

    invoke-virtual {p2, v1, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v1

    invoke-static {v0, v1}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->access$902(Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;Z)Z

    .line 340
    :cond_0
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster$3;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;

    invoke-static {v0}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->access$300(Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;)V

    .line 341
    return-void
.end method
