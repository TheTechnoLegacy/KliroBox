.class public final Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim$R;
.super Ljava/lang/Object;
.source "JbPanelAnim.java"

# interfaces
.implements Landroid/animation/TimeAnimator$TimeListener;
.implements Ljava/lang/Runnable;


# instance fields
.field private final a:Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;


# direct methods
.method constructor <init>(Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim$R;->a:Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;

    return-void
.end method


# virtual methods
.method public onTimeUpdate(Landroid/animation/TimeAnimator;JJ)V
    .locals 1

    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim$R;->a:Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;

    invoke-virtual {v0, p4, p5}, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->tick(J)V

    return-void
.end method

.method public run()V
    .locals 1

    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim$R;->a:Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;

    invoke-virtual {v0}, Lcom/techno/technoui/themes/jellybean/notification/JbPanelAnim;->stop()V

    return-void
.end method
