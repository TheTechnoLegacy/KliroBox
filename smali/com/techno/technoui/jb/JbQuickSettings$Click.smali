.class public Lcom/techno/technoui/jb/JbQuickSettings$Click;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Ljava/lang/Runnable;


# instance fields
.field private final qs:Lcom/techno/technoui/jb/JbQuickSettings;

.field private final slot:I


# direct methods
.method public constructor <init>(Lcom/techno/technoui/jb/JbQuickSettings;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/techno/technoui/jb/JbQuickSettings$Click;->qs:Lcom/techno/technoui/jb/JbQuickSettings;

    iput p2, p0, Lcom/techno/technoui/jb/JbQuickSettings$Click;->slot:I

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    iget-object v0, p0, Lcom/techno/technoui/jb/JbQuickSettings$Click;->qs:Lcom/techno/technoui/jb/JbQuickSettings;

    iget v1, p0, Lcom/techno/technoui/jb/JbQuickSettings$Click;->slot:I

    invoke-virtual {v0, v1}, Lcom/techno/technoui/jb/JbQuickSettings;->onTile(I)V

    return-void
.end method

.method public run()V
    .locals 1

    iget-object v0, p0, Lcom/techno/technoui/jb/JbQuickSettings$Click;->qs:Lcom/techno/technoui/jb/JbQuickSettings;

    invoke-virtual {v0}, Lcom/techno/technoui/jb/JbQuickSettings;->refresh()V

    return-void
.end method
