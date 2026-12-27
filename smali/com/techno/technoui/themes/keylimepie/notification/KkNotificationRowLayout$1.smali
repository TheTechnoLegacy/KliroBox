.class public Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout$1;
.super Landroid/animation/AnimatorListenerAdapter;
.source "JbNotificationRowLayout.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout;

.field final synthetic val$childF:Landroid/view/View;


# direct methods
.method constructor <init>(Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout;Landroid/view/View;)V
    .locals 0

    .prologue
    .line 127
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout$1;->this$0:Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout;

    iput-object p2, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout$1;->val$childF:Landroid/view/View;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 2

    .prologue
    .line 130
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout$1;->this$0:Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout;

    iget-object v0, v0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout;->mAppearingViews:Ljava/util/HashMap;

    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout$1;->val$childF:Landroid/view/View;

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 131
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout$1;->this$0:Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout;

    invoke-virtual {v0}, Lcom/techno/technoui/themes/keylimepie/notification/KkNotificationRowLayout;->requestLayout()V

    .line 132
    return-void
.end method
