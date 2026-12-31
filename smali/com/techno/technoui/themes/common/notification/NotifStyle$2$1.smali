.class public Lcom/techno/technoui/themes/common/notification/NotifStyle$2$1;
.super Ljava/lang/Object;
.source "NotifStyle.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/techno/technoui/themes/common/notification/NotifStyle$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/techno/technoui/themes/common/notification/NotifStyle$2;

.field final synthetic val$out:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/techno/technoui/themes/common/notification/NotifStyle$2;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 85
    iput-object p1, p0, Lcom/techno/technoui/themes/common/notification/NotifStyle$2$1;->this$0:Lcom/techno/technoui/themes/common/notification/NotifStyle$2;

    iput-object p2, p0, Lcom/techno/technoui/themes/common/notification/NotifStyle$2$1;->val$out:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    .line 88
    iget-object v0, p0, Lcom/techno/technoui/themes/common/notification/NotifStyle$2$1;->this$0:Lcom/techno/technoui/themes/common/notification/NotifStyle$2;

    iget-object v0, v0, Lcom/techno/technoui/themes/common/notification/NotifStyle$2;->val$base:Landroid/content/Context;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Couldn\'t change: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/techno/technoui/themes/common/notification/NotifStyle$2$1;->val$out:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 89
    return-void
.end method
