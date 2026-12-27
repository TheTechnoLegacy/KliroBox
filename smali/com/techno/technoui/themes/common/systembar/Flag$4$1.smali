.class public Lcom/techno/technoui/themes/common/systembar/Flag$4$1;
.super Ljava/lang/Object;
.source "Flag.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/techno/technoui/themes/common/systembar/Flag$4;->go()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/techno/technoui/themes/common/systembar/Flag$4;

.field final synthetic val$c:Landroid/content/Context;

.field final synthetic val$msg:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/techno/technoui/themes/common/systembar/Flag$4;Landroid/content/Context;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 255
    iput-object p1, p0, Lcom/techno/technoui/themes/common/systembar/Flag$4$1;->this$0:Lcom/techno/technoui/themes/common/systembar/Flag$4;

    iput-object p2, p0, Lcom/techno/technoui/themes/common/systembar/Flag$4$1;->val$c:Landroid/content/Context;

    iput-object p3, p0, Lcom/techno/technoui/themes/common/systembar/Flag$4$1;->val$msg:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    .line 258
    iget-object v0, p0, Lcom/techno/technoui/themes/common/systembar/Flag$4$1;->val$c:Landroid/content/Context;

    iget-object v1, p0, Lcom/techno/technoui/themes/common/systembar/Flag$4$1;->val$msg:Ljava/lang/String;

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 259
    return-void
.end method
