.class public Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel$3;
.super Ljava/lang/Object;
.source "JbNotificationPanel.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;-><init>(Landroid/accessibilityservice/AccessibilityService;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;


# direct methods
.method constructor <init>(Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;)V
    .locals 0

    .prologue
    .line 158
    iput-object p1, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel$3;->this$0:Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 1

    .prologue
    .line 160
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel$3;->this$0:Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;

    invoke-virtual {v0, p2}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->handleTouch(Landroid/view/MotionEvent;)Z

    .line 161
    const/4 v0, 0x1

    return v0
.end method
