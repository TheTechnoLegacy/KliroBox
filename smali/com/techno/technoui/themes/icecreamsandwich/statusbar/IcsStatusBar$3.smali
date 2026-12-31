.class public Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar$3;
.super Landroid/content/BroadcastReceiver;
.source "IcsStatusBar.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;


# direct methods
.method constructor <init>(Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;)V
    .locals 0

    .prologue
    .line 267
    iput-object p1, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar$3;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 7

    .prologue
    const/4 v0, 0x2

    const/4 v2, 0x1

    const/4 v1, 0x0

    .line 270
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v3

    .line 271
    const-string v4, "android.location.GPS_ENABLED_CHANGE"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_0

    const-string v4, "android.location.GPS_FIX_CHANGE"

    .line 272
    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_4

    .line 273
    :cond_0
    const-string v4, "enabled"

    invoke-virtual {p2, v4, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v4

    .line 275
    const-string v5, "android.location.GPS_FIX_CHANGE"

    invoke-virtual {v5, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    if-eqz v4, :cond_2

    .line 282
    :goto_0
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar$3;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;

    invoke-static {v1}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->access$300(Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;)I

    move-result v1

    if-eq v0, v1, :cond_1

    .line 283
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar$3;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;

    invoke-static {v1, v0}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->access$302(Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;I)I

    .line 284
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar$3;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;

    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar$3;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;

    invoke-static {v1}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->access$400(Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;)[Landroid/service/notification/StatusBarNotification;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->setNotifications([Landroid/service/notification/StatusBarNotification;)V

    .line 300
    :cond_1
    :goto_1
    return-void

    .line 277
    :cond_2
    const-string v0, "android.location.GPS_ENABLED_CHANGE"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    if-nez v4, :cond_3

    move v0, v1

    .line 278
    goto :goto_0

    :cond_3
    move v0, v2

    .line 280
    goto :goto_0

    .line 288
    :cond_4
    const-string v3, "android.intent.action.BATTERY_CHANGED"

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_8

    .line 289
    const-string v3, "level"

    invoke-virtual {p2, v3, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v3

    .line 290
    const-string v4, "scale"

    const/16 v5, 0x64

    invoke-virtual {p2, v4, v5}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v4

    .line 291
    const-string v5, "status"

    const/4 v6, -0x1

    invoke-virtual {p2, v5, v6}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v5

    .line 292
    if-eq v5, v0, :cond_5

    const/4 v0, 0x5

    if-ne v5, v0, :cond_6

    :cond_5
    move v1, v2

    .line 294
    :cond_6
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar$3;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;

    invoke-static {v0}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->access$500(Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;)Landroid/widget/ImageView;

    move-result-object v2

    if-eqz v1, :cond_7

    .line 295
    const v0, 0x7f02002a

    .line 294
    :goto_2
    invoke-virtual {v2, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 296
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar$3;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;

    invoke-static {v0}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->access$500(Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;)Landroid/widget/ImageView;

    move-result-object v0

    mul-int/lit8 v1, v3, 0x64

    div-int/2addr v1, v4

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageLevel(I)V

    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar$3;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;

    invoke-virtual {v0, v1}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->batText(I)V

    goto :goto_1

    .line 295
    :cond_7
    const v0, 0x7f020021

    goto :goto_2

    .line 298
    :cond_8
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar$3;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;

    invoke-static {v0}, Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;->access$600(Lcom/techno/technoui/themes/icecreamsandwich/statusbar/IcsStatusBar;)V

    goto :goto_1
.end method
