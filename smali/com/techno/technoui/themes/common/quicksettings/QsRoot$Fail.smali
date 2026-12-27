.class public Lcom/techno/technoui/themes/common/quicksettings/QsRoot$Fail;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final closer:Ljava/lang/Runnable;

.field final ctx:Landroid/content/Context;

.field final it:Landroid/content/Intent;


# direct methods
.method constructor <init>(Landroid/content/Context;Landroid/content/Intent;Ljava/lang/Runnable;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/techno/technoui/themes/common/quicksettings/QsRoot$Fail;->ctx:Landroid/content/Context;

    iput-object p2, p0, Lcom/techno/technoui/themes/common/quicksettings/QsRoot$Fail;->it:Landroid/content/Intent;

    iput-object p3, p0, Lcom/techno/technoui/themes/common/quicksettings/QsRoot$Fail;->closer:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    iget-object v0, p0, Lcom/techno/technoui/themes/common/quicksettings/QsRoot$Fail;->closer:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    :cond_0
    iget-object v0, p0, Lcom/techno/technoui/themes/common/quicksettings/QsRoot$Fail;->it:Landroid/content/Intent;

    if-eqz v0, :cond_1

    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    iget-object v2, p0, Lcom/techno/technoui/themes/common/quicksettings/QsRoot$Fail;->ctx:Landroid/content/Context;

    if-eqz v2, :cond_1

    :try_start_0
    invoke-virtual {v2, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_1
    return-void
.end method
