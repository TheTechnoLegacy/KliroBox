.class public final Lcom/techno/technoui/themes/keylimepie/notification/KkFlipVis;
.super Landroid/animation/AnimatorListenerAdapter;
.source "KkFlipVis.java"


# instance fields
.field private final v:Landroid/view/View;

.field private final vis:I


# direct methods
.method constructor <init>(Landroid/view/View;I)V
    .locals 0

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkFlipVis;->v:Landroid/view/View;

    iput p2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkFlipVis;->vis:I

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 2

    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkFlipVis;->v:Landroid/view/View;

    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkFlipVis;->vis:I

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method
