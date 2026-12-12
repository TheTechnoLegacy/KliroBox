.class final Lcom/techno/technoui/jb/JbPanelAnim$R;
.super Ljava/lang/Object;
.source "JbPanelAnim.java"

# interfaces
.implements Landroid/animation/TimeAnimator$TimeListener;
.implements Ljava/lang/Runnable;


# instance fields
.field private final a:Lcom/techno/technoui/jb/JbPanelAnim;


# direct methods
.method constructor <init>(Lcom/techno/technoui/jb/JbPanelAnim;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/techno/technoui/jb/JbPanelAnim$R;->a:Lcom/techno/technoui/jb/JbPanelAnim;

    return-void
.end method


# virtual methods
.method public onTimeUpdate(Landroid/animation/TimeAnimator;JJ)V
    .locals 1

    iget-object v0, p0, Lcom/techno/technoui/jb/JbPanelAnim$R;->a:Lcom/techno/technoui/jb/JbPanelAnim;

    invoke-virtual {v0, p4, p5}, Lcom/techno/technoui/jb/JbPanelAnim;->tick(J)V

    return-void
.end method

.method public run()V
    .locals 1

    iget-object v0, p0, Lcom/techno/technoui/jb/JbPanelAnim$R;->a:Lcom/techno/technoui/jb/JbPanelAnim;

    invoke-virtual {v0}, Lcom/techno/technoui/jb/JbPanelAnim;->stop()V

    return-void
.end method
