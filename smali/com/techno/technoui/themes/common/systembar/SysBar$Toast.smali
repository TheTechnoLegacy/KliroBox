.class public final Lcom/techno/technoui/themes/common/systembar/SysBar$Toast;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final c:Landroid/content/Context;

.field final m:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/techno/technoui/themes/common/systembar/SysBar$Toast;->c:Landroid/content/Context;

    iput-object p2, p0, Lcom/techno/technoui/themes/common/systembar/SysBar$Toast;->m:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    :try_start_0
    iget-object v0, p0, Lcom/techno/technoui/themes/common/systembar/SysBar$Toast;->c:Landroid/content/Context;

    iget-object v1, p0, Lcom/techno/technoui/themes/common/systembar/SysBar$Toast;->m:Ljava/lang/String;

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    return-void
.end method
