.class public Lcom/techno/technoui/themes/gingerbread/notification/GbNotificationRowLayout$2;
.super Landroid/animation/AnimatorListenerAdapter;
.source "JbNotificationRowLayout.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/techno/technoui/themes/gingerbread/notification/GbNotificationRowLayout;->removeView(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/techno/technoui/themes/gingerbread/notification/GbNotificationRowLayout;

.field final synthetic val$childF:Landroid/view/View;


# direct methods
.method constructor <init>(Lcom/techno/technoui/themes/gingerbread/notification/GbNotificationRowLayout;Landroid/view/View;)V
    .locals 0

    .prologue
    .line 207
    iput-object p1, p0, Lcom/techno/technoui/themes/gingerbread/notification/GbNotificationRowLayout$2;->this$0:Lcom/techno/technoui/themes/gingerbread/notification/GbNotificationRowLayout;

    iput-object p2, p0, Lcom/techno/technoui/themes/gingerbread/notification/GbNotificationRowLayout$2;->val$childF:Landroid/view/View;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 2

    .prologue
    .line 210
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/GbNotificationRowLayout$2;->this$0:Lcom/techno/technoui/themes/gingerbread/notification/GbNotificationRowLayout;

    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/GbNotificationRowLayout$2;->val$childF:Landroid/view/View;

    invoke-static {v0, v1}, Lcom/techno/technoui/themes/gingerbread/notification/GbNotificationRowLayout;->access$001(Lcom/techno/technoui/themes/gingerbread/notification/GbNotificationRowLayout;Landroid/view/View;)V

    .line 211
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/GbNotificationRowLayout$2;->this$0:Lcom/techno/technoui/themes/gingerbread/notification/GbNotificationRowLayout;

    iget-object v0, v0, Lcom/techno/technoui/themes/gingerbread/notification/GbNotificationRowLayout;->mDisappearingViews:Ljava/util/HashMap;

    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/notification/GbNotificationRowLayout$2;->val$childF:Landroid/view/View;

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 212
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/GbNotificationRowLayout$2;->this$0:Lcom/techno/technoui/themes/gingerbread/notification/GbNotificationRowLayout;

    invoke-virtual {v0}, Lcom/techno/technoui/themes/gingerbread/notification/GbNotificationRowLayout;->requestLayout()V

    .line 213
    return-void
.end method
