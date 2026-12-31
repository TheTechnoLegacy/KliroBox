.class public Lcom/techno/technoui/themes/common/quicksettings/QsRoot$Act;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final closer:Ljava/lang/Runnable;

.field final cmd:Ljava/lang/String;

.field final ctx:Landroid/content/Context;

.field final it:Landroid/content/Intent;


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/String;Landroid/content/Intent;Ljava/lang/Runnable;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/techno/technoui/themes/common/quicksettings/QsRoot$Act;->ctx:Landroid/content/Context;

    iput-object p2, p0, Lcom/techno/technoui/themes/common/quicksettings/QsRoot$Act;->cmd:Ljava/lang/String;

    iput-object p3, p0, Lcom/techno/technoui/themes/common/quicksettings/QsRoot$Act;->it:Landroid/content/Intent;

    iput-object p4, p0, Lcom/techno/technoui/themes/common/quicksettings/QsRoot$Act;->closer:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    :try_start_run
    iget-object v0, p0, Lcom/techno/technoui/themes/common/quicksettings/QsRoot$Act;->cmd:Ljava/lang/String;

    invoke-static {v0}, Lcom/techno/technoui/themes/common/quicksettings/QsRoot;->ok(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    new-instance v1, Lcom/techno/technoui/themes/common/quicksettings/QsRoot$Fail;

    iget-object v2, p0, Lcom/techno/technoui/themes/common/quicksettings/QsRoot$Act;->ctx:Landroid/content/Context;

    iget-object v3, p0, Lcom/techno/technoui/themes/common/quicksettings/QsRoot$Act;->it:Landroid/content/Intent;

    iget-object v4, p0, Lcom/techno/technoui/themes/common/quicksettings/QsRoot$Act;->closer:Ljava/lang/Runnable;

    invoke-direct {v1, v2, v3, v4}, Lcom/techno/technoui/themes/common/quicksettings/QsRoot$Fail;-><init>(Landroid/content/Context;Landroid/content/Intent;Ljava/lang/Runnable;)V

    new-instance v2, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    invoke-virtual {v2, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_run
    .catch Ljava/lang/Throwable; {:try_start_run .. :try_end_run} :catch_run

    :cond_0
    :catch_run
    return-void
.end method
