.class public Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme$4;
.super Ljava/lang/Object;
.source "IcsTheme.java"

# interfaces
.implements Lcom/techno/technoui/themes/icecreamsandwich/navigationbar/IcsKeyButton$Interceptor;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;


# direct methods
.method constructor <init>(Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;)V
    .locals 0

    .prologue
    .line 122
    iput-object p1, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme$4;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onKeyAction(I)Z
    .locals 3

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 124
    iget-object v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme$4;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;

    invoke-static {v2}, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->access$300(Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;)Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;

    move-result-object v2

    if-eqz v2, :cond_1

    iget-object v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme$4;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;

    invoke-static {v2}, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->access$300(Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;)Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;

    move-result-object v2

    invoke-virtual {v2}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->isOpen()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 125
    iget-object v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme$4;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;

    invoke-static {v2}, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->access$300(Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;)Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;

    move-result-object v2

    invoke-virtual {v2}, Lcom/techno/technoui/themes/icecreamsandwich/notification/IcsNotificationPanel;->collapse()V

    .line 126
    if-ne p1, v0, :cond_0

    .line 128
    :goto_0
    return v0

    :cond_0
    move v0, v1

    .line 126
    goto :goto_0

    :cond_1
    move v0, v1

    .line 128
    goto :goto_0
.end method
