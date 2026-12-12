.class Lcom/techno/technoui/ics/IcsTheme$2;
.super Ljava/lang/Object;
.source "IcsTheme.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/techno/technoui/ics/IcsTheme;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/techno/technoui/ics/IcsTheme;


# direct methods
.method constructor <init>(Lcom/techno/technoui/ics/IcsTheme;)V
    .locals 0

    .prologue
    .line 78
    iput-object p1, p0, Lcom/techno/technoui/ics/IcsTheme$2;->this$0:Lcom/techno/technoui/ics/IcsTheme;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 1

    .prologue
    .line 80
    iget-object v0, p0, Lcom/techno/technoui/ics/IcsTheme$2;->this$0:Lcom/techno/technoui/ics/IcsTheme;

    invoke-static {v0}, Lcom/techno/technoui/ics/IcsTheme;->access$300(Lcom/techno/technoui/ics/IcsTheme;)Lcom/techno/technoui/ics/IcsNotificationPanel;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/techno/technoui/ics/IcsTheme$2;->this$0:Lcom/techno/technoui/ics/IcsTheme;

    invoke-static {v0}, Lcom/techno/technoui/ics/IcsTheme;->access$300(Lcom/techno/technoui/ics/IcsTheme;)Lcom/techno/technoui/ics/IcsNotificationPanel;

    move-result-object v0

    invoke-virtual {v0, p2}, Lcom/techno/technoui/ics/IcsNotificationPanel;->interceptTouchEvent(Landroid/view/MotionEvent;)Z

    .line 81
    :cond_0
    const/4 v0, 0x1

    return v0
.end method
