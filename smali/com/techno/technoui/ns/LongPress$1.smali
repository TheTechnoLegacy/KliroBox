.class Lcom/techno/technoui/ns/LongPress$1;
.super Ljava/lang/Object;
.source "LongPress.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/techno/technoui/ns/LongPress;->track(Ljava/lang/Object;Landroid/view/MotionEvent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$child:Landroid/view/View;


# direct methods
.method constructor <init>(Landroid/view/View;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 64
    iput-object p1, p0, Lcom/techno/technoui/ns/LongPress$1;->val$child:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .prologue
    .line 67
    const/4 v0, 0x0

    sput-object v0, Lcom/techno/technoui/ns/LongPress;->pending:Ljava/lang/Runnable;

    .line 68
    iget-object v0, p0, Lcom/techno/technoui/ns/LongPress$1;->val$child:Landroid/view/View;

    invoke-static {v0}, Lcom/techno/technoui/ns/LongPress;->fire(Landroid/view/View;)V

    .line 69
    return-void
.end method
