.class public Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSystemIcons$1;
.super Landroid/content/BroadcastReceiver;
.source "IcsSystemIcons.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSystemIcons;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSystemIcons;


# direct methods
.method constructor <init>(Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSystemIcons;)V
    .locals 0

    .prologue
    .line 108
    iput-object p1, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSystemIcons$1;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSystemIcons;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 5

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 111
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v2

    .line 112
    const-string v3, "android.bluetooth.adapter.action.STATE_CHANGED"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 113
    const-string v2, "android.bluetooth.adapter.extra.STATE"

    const/high16 v3, -0x80000000

    invoke-virtual {p2, v2, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    .line 114
    iget-object v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSystemIcons$1;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSystemIcons;

    const/16 v4, 0xc

    if-ne v2, v4, :cond_0

    :goto_0
    invoke-static {v3, v0}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSystemIcons;->access$002(Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSystemIcons;Z)Z

    .line 115
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSystemIcons$1;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSystemIcons;

    invoke-static {v0, v1}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSystemIcons;->access$102(Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSystemIcons;Z)Z

    .line 116
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSystemIcons$1;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSystemIcons;

    invoke-static {v0}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSystemIcons;->access$200(Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSystemIcons;)V

    .line 128
    :goto_1
    return-void

    :cond_0
    move v0, v1

    .line 114
    goto :goto_0

    .line 117
    :cond_1
    const-string v3, "android.bluetooth.adapter.action.CONNECTION_STATE_CHANGED"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 118
    const-string v2, "android.bluetooth.adapter.extra.CONNECTION_STATE"

    invoke-virtual {p2, v2, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    .line 120
    iget-object v3, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSystemIcons$1;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSystemIcons;

    const/4 v4, 0x2

    if-ne v2, v4, :cond_2

    :goto_2
    invoke-static {v3, v0}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSystemIcons;->access$102(Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSystemIcons;Z)Z

    .line 121
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSystemIcons$1;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSystemIcons;

    invoke-static {v0}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSystemIcons;->access$200(Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSystemIcons;)V

    goto :goto_1

    :cond_2
    move v0, v1

    .line 120
    goto :goto_2

    .line 122
    :cond_3
    const-string v0, "android.media.RINGER_MODE_CHANGED"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    const-string v0, "android.media.VIBRATE_SETTING_CHANGED"

    .line 123
    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 124
    :cond_4
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSystemIcons$1;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSystemIcons;

    invoke-static {v0}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSystemIcons;->access$300(Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSystemIcons;)V

    goto :goto_1

    .line 126
    :cond_5
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSystemIcons$1;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSystemIcons;

    invoke-static {v0}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSystemIcons;->access$400(Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsSystemIcons;)V

    goto :goto_1
.end method
