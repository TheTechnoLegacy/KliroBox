.class public Lcom/techno/technoui/themes/common/quicksettings/QsWatch$1;
.super Ljava/lang/Object;
.source "QsWatch.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/techno/technoui/themes/common/quicksettings/QsWatch;->onSharedPreferenceChanged(Landroid/content/SharedPreferences;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/techno/technoui/themes/common/quicksettings/QsWatch;


# direct methods
.method constructor <init>(Lcom/techno/technoui/themes/common/quicksettings/QsWatch;)V
    .locals 0

    .prologue
    .line 23
    iput-object p1, p0, Lcom/techno/technoui/themes/common/quicksettings/QsWatch$1;->this$0:Lcom/techno/technoui/themes/common/quicksettings/QsWatch;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    .line 26
    :try_start_0
    iget-object v0, p0, Lcom/techno/technoui/themes/common/quicksettings/QsWatch$1;->this$0:Lcom/techno/technoui/themes/common/quicksettings/QsWatch;

    iget-object v0, v0, Lcom/techno/technoui/themes/common/quicksettings/QsWatch;->v:Landroid/view/View;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "rebuild"

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iget-object v1, p0, Lcom/techno/technoui/themes/common/quicksettings/QsWatch$1;->this$0:Lcom/techno/technoui/themes/common/quicksettings/QsWatch;

    iget-object v1, v1, Lcom/techno/technoui/themes/common/quicksettings/QsWatch;->v:Landroid/view/View;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 29
    :goto_0
    return-void

    .line 27
    :catch_0
    move-exception v0

    goto :goto_0
.end method
