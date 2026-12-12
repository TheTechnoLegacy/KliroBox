.class final Lcom/techno/technoui/kk/KkPanelAnim$R;
.super Ljava/lang/Object;
.source "KkPanelAnim.java"

# interfaces
.implements Landroid/animation/TimeAnimator$TimeListener;
.implements Ljava/lang/Runnable;


# instance fields
.field private final a:Lcom/techno/technoui/kk/KkPanelAnim;


# direct methods
.method constructor <init>(Lcom/techno/technoui/kk/KkPanelAnim;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/techno/technoui/kk/KkPanelAnim$R;->a:Lcom/techno/technoui/kk/KkPanelAnim;

    return-void
.end method


# virtual methods
.method public onTimeUpdate(Landroid/animation/TimeAnimator;JJ)V
    .locals 1

    iget-object v0, p0, Lcom/techno/technoui/kk/KkPanelAnim$R;->a:Lcom/techno/technoui/kk/KkPanelAnim;

    invoke-virtual {v0, p4, p5}, Lcom/techno/technoui/kk/KkPanelAnim;->tick(J)V

    return-void
.end method

.method public run()V
    .locals 1

    iget-object v0, p0, Lcom/techno/technoui/kk/KkPanelAnim$R;->a:Lcom/techno/technoui/kk/KkPanelAnim;

    invoke-virtual {v0}, Lcom/techno/technoui/kk/KkPanelAnim;->stop()V

    return-void
.end method
