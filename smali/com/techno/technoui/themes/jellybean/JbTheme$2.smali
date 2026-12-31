.class public Lcom/techno/technoui/themes/jellybean/JbTheme$2;
.super Ljava/lang/Object;
.source "JbTheme.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/techno/technoui/themes/jellybean/JbTheme;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/techno/technoui/themes/jellybean/JbTheme;


# direct methods
.method constructor <init>(Lcom/techno/technoui/themes/jellybean/JbTheme;)V
    .locals 0

    .prologue
    .line 78
    iput-object p1, p0, Lcom/techno/technoui/themes/jellybean/JbTheme$2;->this$0:Lcom/techno/technoui/themes/jellybean/JbTheme;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 1

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/techno/technoui/themes/icsmr/systembar/JbTab;->on(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :tabt_no

    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/JbTheme$2;->this$0:Lcom/techno/technoui/themes/jellybean/JbTheme;

    invoke-static {v0}, Lcom/techno/technoui/themes/jellybean/JbTheme;->access$300(Lcom/techno/technoui/themes/jellybean/JbTheme;)Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;

    move-result-object v0

    invoke-static {v0, p1, p2}, Lcom/techno/technoui/themes/icsmr/systembar/JbTab;->touch(Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;Landroid/view/View;Landroid/view/MotionEvent;)Z

    const/4 v0, 0x1

    return v0

    :tabt_no

    .prologue
    .line 80
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/JbTheme$2;->this$0:Lcom/techno/technoui/themes/jellybean/JbTheme;

    invoke-static {v0}, Lcom/techno/technoui/themes/jellybean/JbTheme;->access$300(Lcom/techno/technoui/themes/jellybean/JbTheme;)Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/JbTheme$2;->this$0:Lcom/techno/technoui/themes/jellybean/JbTheme;

    invoke-static {v0}, Lcom/techno/technoui/themes/jellybean/JbTheme;->access$300(Lcom/techno/technoui/themes/jellybean/JbTheme;)Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;

    move-result-object v0

    invoke-virtual {v0, p2}, Lcom/techno/technoui/themes/jellybean/notification/JbNotificationPanel;->interceptTouchEvent(Landroid/view/MotionEvent;)Z

    .line 81
    :cond_0
    const/4 v0, 0x1

    return v0
.end method
