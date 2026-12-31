.class public Lcom/techno/technoui/themes/common/notification/NotifStyle$1$1;
.super Ljava/lang/Object;
.source "NotifStyle.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/techno/technoui/themes/common/notification/NotifStyle$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/techno/technoui/themes/common/notification/NotifStyle$1;

.field final synthetic val$out:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/techno/technoui/themes/common/notification/NotifStyle$1;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 62
    iput-object p1, p0, Lcom/techno/technoui/themes/common/notification/NotifStyle$1$1;->this$0:Lcom/techno/technoui/themes/common/notification/NotifStyle$1;

    iput-object p2, p0, Lcom/techno/technoui/themes/common/notification/NotifStyle$1$1;->val$out:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    .prologue
    const/16 v6, 0xa0

    const/4 v4, 0x1

    const/4 v3, 0x0

    const/4 v7, 0x4

    .line 65
    iget-object v0, p0, Lcom/techno/technoui/themes/common/notification/NotifStyle$1$1;->val$out:Ljava/lang/String;

    const-string v1, "\u0001"

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    .line 66
    array-length v0, v5

    if-lt v0, v7, :cond_0

    const-string v0, "OK"

    aget-object v1, v5, v3

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 67
    :cond_0
    iget-object v0, p0, Lcom/techno/technoui/themes/common/notification/NotifStyle$1$1;->this$0:Lcom/techno/technoui/themes/common/notification/NotifStyle$1;

    iget-object v1, v0, Lcom/techno/technoui/themes/common/notification/NotifStyle$1;->val$base:Landroid/content/Context;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "No adjustable style (needs Root): "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 68
    iget-object v0, p0, Lcom/techno/technoui/themes/common/notification/NotifStyle$1$1;->val$out:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-le v0, v6, :cond_1

    iget-object v0, p0, Lcom/techno/technoui/themes/common/notification/NotifStyle$1$1;->val$out:Ljava/lang/String;

    invoke-virtual {v0, v3, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    :goto_0
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 67
    invoke-static {v1, v0, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    .line 68
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 72
    :goto_1
    return-void

    .line 68
    :cond_1
    iget-object v0, p0, Lcom/techno/technoui/themes/common/notification/NotifStyle$1$1;->val$out:Ljava/lang/String;

    goto :goto_0

    .line 71
    :cond_2
    iget-object v0, p0, Lcom/techno/technoui/themes/common/notification/NotifStyle$1$1;->this$0:Lcom/techno/technoui/themes/common/notification/NotifStyle$1;

    iget-object v0, v0, Lcom/techno/technoui/themes/common/notification/NotifStyle$1;->val$base:Landroid/content/Context;

    iget-object v1, p0, Lcom/techno/technoui/themes/common/notification/NotifStyle$1$1;->this$0:Lcom/techno/technoui/themes/common/notification/NotifStyle$1;

    iget-object v1, v1, Lcom/techno/technoui/themes/common/notification/NotifStyle$1;->val$sbn:Landroid/service/notification/StatusBarNotification;

    aget-object v2, v5, v4

    const/4 v3, 0x2

    aget-object v3, v5, v3

    const/4 v4, 0x3

    aget-object v4, v5, v4

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    array-length v6, v5

    if-le v6, v7, :cond_3

    aget-object v5, v5, v7

    :goto_2
    invoke-static/range {v0 .. v5}, Lcom/techno/technoui/themes/common/notification/NotifStyle;->build(Landroid/content/Context;Landroid/service/notification/StatusBarNotification;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    goto :goto_1

    :cond_3
    const-string v5, ""

    goto :goto_2
.end method
