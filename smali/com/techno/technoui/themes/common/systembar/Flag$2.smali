.class public Lcom/techno/technoui/themes/common/systembar/Flag$2;
.super Ljava/lang/Object;
.source "Flag.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/techno/technoui/themes/common/systembar/Flag;->set(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$quick:Z


# direct methods
.method constructor <init>(Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 130
    iput-boolean p1, p0, Lcom/techno/technoui/themes/common/systembar/Flag$2;->val$quick:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 134
    :try_start_0
    iget-boolean v0, p0, Lcom/techno/technoui/themes/common/systembar/Flag$2;->val$quick:Z

    if-nez v0, :cond_0

    .line 135
    const-wide/16 v4, 0x190

    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_1

    .line 142
    :cond_0
    :goto_0
    const-class v3, Lcom/techno/technoui/themes/common/systembar/Flag;

    monitor-enter v3

    .line 143
    :try_start_1
    sget v0, Lcom/techno/technoui/themes/common/systembar/Flag;->want:I

    .line 144
    sget v4, Lcom/techno/technoui/themes/common/systembar/Flag;->applied:I

    if-ne v0, v4, :cond_1

    .line 145
    const/4 v0, 0x0

    sput-boolean v0, Lcom/techno/technoui/themes/common/systembar/Flag;->running:Z

    .line 146
    monitor-exit v3

    return-void

    .line 148
    :cond_1
    sput v0, Lcom/techno/technoui/themes/common/systembar/Flag;->applied:I

    .line 149
    monitor-exit v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 150
    if-ne v0, v1, :cond_2

    move v0, v1

    :goto_1
    invoke-static {v0}, Lcom/techno/technoui/themes/common/systembar/Flag;->apply(Z)V

    .line 152
    const-wide/16 v4, 0xc8

    :try_start_2
    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_0

    .line 153
    :catch_0
    move-exception v0

    goto :goto_0

    .line 149
    :catchall_0
    move-exception v0

    :try_start_3
    monitor-exit v3
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw v0

    :cond_2
    move v0, v2

    .line 150
    goto :goto_1

    .line 137
    :catch_1
    move-exception v0

    goto :goto_0
.end method
