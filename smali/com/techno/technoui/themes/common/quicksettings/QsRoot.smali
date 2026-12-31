.class public final Lcom/techno/technoui/themes/common/quicksettings/QsRoot;
.super Ljava/lang/Object;


# static fields
.field static st:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x0

    sput v0, Lcom/techno/technoui/themes/common/quicksettings/QsRoot;->st:I

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static act(Landroid/content/Context;Ljava/lang/String;Landroid/content/Intent;Ljava/lang/Runnable;)V
    .locals 2

    :try_start_act
    new-instance v0, Lcom/techno/technoui/themes/common/quicksettings/QsRoot$Act;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/techno/technoui/themes/common/quicksettings/QsRoot$Act;-><init>(Landroid/content/Context;Ljava/lang/String;Landroid/content/Intent;Ljava/lang/Runnable;)V

    new-instance v1, Ljava/lang/Thread;

    invoke-direct {v1, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v1}, Ljava/lang/Thread;->start()V
    :try_end_act
    .catch Ljava/lang/Throwable; {:try_start_act .. :try_end_act} :catch_act

    :catch_act
    return-void
.end method

.method static drain(Ljava/io/InputStream;)V
    .locals 3

    :try_start_0
    const/16 v0, 0x200

    new-array v0, v0, [B

    :cond_0
    invoke-virtual {p0, v0}, Ljava/io/InputStream;->read([B)I

    move-result v1

    if-gtz v1, :cond_0
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method static ok(Ljava/lang/String;)Z
    .locals 5

    :try_start_0
    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "su"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "-c"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    aput-object p0, v0, v1

    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/Runtime;->exec([Ljava/lang/String;)Ljava/lang/Process;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v1

    invoke-static {v1}, Lcom/techno/technoui/themes/common/quicksettings/QsRoot;->drain(Ljava/io/InputStream;)V

    invoke-virtual {v0}, Ljava/lang/Process;->getErrorStream()Ljava/io/InputStream;

    move-result-object v1

    invoke-static {v1}, Lcom/techno/technoui/themes/common/quicksettings/QsRoot;->drain(Ljava/io/InputStream;)V

    invoke-virtual {v0}, Ljava/lang/Process;->waitFor()I

    move-result v0
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    sput v0, Lcom/techno/technoui/themes/common/quicksettings/QsRoot;->st:I

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x2

    sput v0, Lcom/techno/technoui/themes/common/quicksettings/QsRoot;->st:I

    const/4 v0, 0x0

    return v0

    :catch_0
    move-exception v0

    const/4 v0, 0x2

    sput v0, Lcom/techno/technoui/themes/common/quicksettings/QsRoot;->st:I

    const/4 v0, 0x0

    return v0
.end method
