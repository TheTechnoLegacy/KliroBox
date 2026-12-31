.class public Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster$1;
.super Ljava/lang/Object;
.source "IcsSignalCluster.java"

# interfaces
.implements Ljava/lang/Runnable;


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
    .line 236
    iput-object p1, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster$1;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 10

    .prologue
    .line 240
    invoke-static {}, Landroid/net/TrafficStats;->getTotalRxPackets()J

    move-result-wide v0

    .line 241
    invoke-static {}, Landroid/net/TrafficStats;->getTotalTxPackets()J

    move-result-wide v4

    .line 242
    invoke-static {}, Landroid/net/TrafficStats;->getMobileRxPackets()J

    move-result-wide v2

    .line 243
    invoke-static {}, Landroid/net/TrafficStats;->getMobileTxPackets()J

    move-result-wide v6

    .line 244
    const-wide/16 v8, -0x1

    cmp-long v8, v0, v8

    if-eqz v8, :cond_0

    const-wide/16 v8, -0x1

    cmp-long v8, v4, v8

    if-eqz v8, :cond_0

    const-wide/16 v8, -0x1

    cmp-long v8, v2, v8

    if-eqz v8, :cond_0

    const-wide/16 v8, -0x1

    cmp-long v8, v6, v8

    if-nez v8, :cond_4

    .line 246
    :cond_0
    invoke-static {}, Landroid/net/TrafficStats;->getTotalRxBytes()J

    move-result-wide v0

    invoke-static {}, Landroid/net/TrafficStats;->getMobileRxBytes()J

    move-result-wide v2

    sub-long v2, v0, v2

    .line 247
    invoke-static {}, Landroid/net/TrafficStats;->getTotalTxBytes()J

    move-result-wide v0

    invoke-static {}, Landroid/net/TrafficStats;->getMobileTxBytes()J

    move-result-wide v4

    sub-long/2addr v0, v4

    .line 253
    :goto_0
    const/4 v4, 0x0

    .line 254
    iget-object v5, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster$1;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;

    invoke-static {v5}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->access$000(Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;)J

    move-result-wide v6

    const-wide/16 v8, 0x0

    cmp-long v5, v6, v8

    if-ltz v5, :cond_1

    iget-object v5, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster$1;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;

    invoke-static {v5}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->access$100(Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;)J

    move-result-wide v6

    const-wide/16 v8, 0x0

    cmp-long v5, v6, v8

    if-ltz v5, :cond_1

    .line 255
    iget-object v4, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster$1;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;

    invoke-static {v4}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->access$000(Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;)J

    move-result-wide v4

    cmp-long v4, v2, v4

    if-lez v4, :cond_5

    const/4 v4, 0x1

    .line 256
    :goto_1
    iget-object v5, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster$1;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;

    invoke-static {v5}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->access$100(Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;)J

    move-result-wide v6

    cmp-long v5, v0, v6

    if-lez v5, :cond_6

    const/4 v5, 0x1

    .line 257
    :goto_2
    if-eqz v4, :cond_7

    if-eqz v5, :cond_7

    const/4 v4, 0x3

    .line 259
    :cond_1
    :goto_3
    iget-object v5, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster$1;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;

    invoke-static {v5, v2, v3}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->access$002(Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;J)J

    .line 260
    iget-object v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster$1;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;

    invoke-static {v2, v0, v1}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->access$102(Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;J)J

    .line 262
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster$1;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;

    invoke-static {v0}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->access$200(Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;)I

    move-result v0

    if-eq v4, v0, :cond_2

    .line 263
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster$1;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;

    invoke-static {v0, v4}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->access$202(Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;I)I

    .line 264
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster$1;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;

    invoke-static {v0}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->access$300(Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;)V

    .line 266
    :cond_2
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster$1;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;

    invoke-static {v0}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->access$400(Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 267
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster$1;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;

    invoke-static {v0}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;->access$500(Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSignalCluster;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v2, 0x3e8

    invoke-virtual {v0, p0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 269
    :cond_3
    return-void

    .line 249
    :cond_4
    sub-long v2, v0, v2

    .line 250
    sub-long v0, v4, v6

    goto :goto_0

    .line 255
    :cond_5
    const/4 v4, 0x0

    goto :goto_1

    .line 256
    :cond_6
    const/4 v5, 0x0

    goto :goto_2

    .line 257
    :cond_7
    if-eqz v4, :cond_8

    const/4 v4, 0x1

    goto :goto_3

    :cond_8
    if-eqz v5, :cond_9

    const/4 v4, 0x2

    goto :goto_3

    :cond_9
    const/4 v4, 0x0

    goto :goto_3
.end method
