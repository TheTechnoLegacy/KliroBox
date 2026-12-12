.class Lcom/techno/technoui/qs/QsExtra$3;
.super Ljava/lang/Object;
.source "QsExtra.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/techno/technoui/qs/QsExtra;->click(Landroid/accessibilityservice/AccessibilityService;ILjava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$act:I

.field final synthetic val$s:Landroid/accessibilityservice/AccessibilityService;


# direct methods
.method constructor <init>(Landroid/accessibilityservice/AccessibilityService;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 160
    iput-object p1, p0, Lcom/techno/technoui/qs/QsExtra$3;->val$s:Landroid/accessibilityservice/AccessibilityService;

    iput p2, p0, Lcom/techno/technoui/qs/QsExtra$3;->val$act:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .prologue
    .line 162
    iget-object v0, p0, Lcom/techno/technoui/qs/QsExtra$3;->val$s:Landroid/accessibilityservice/AccessibilityService;

    iget v1, p0, Lcom/techno/technoui/qs/QsExtra$3;->val$act:I

    invoke-virtual {v0, v1}, Landroid/accessibilityservice/AccessibilityService;->performGlobalAction(I)Z

    .line 163
    return-void
.end method
