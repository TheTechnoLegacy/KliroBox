.class public Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme$3;
.super Ljava/lang/Object;
.source "IcsTheme.java"

# interfaces
.implements Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;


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
    .line 86
    iput-object p1, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme$3;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSharedPreferenceChanged(Landroid/content/SharedPreferences;Ljava/lang/String;)V
    .locals 2

    .prologue
    .line 88
    const-string v0, "use_notification_panel"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 89
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme$3;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;

    invoke-static {v0}, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->access$400(Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;)V

    .line 100
    :cond_0
    :goto_0
    return-void

    .line 90
    :cond_1
    const-string v0, "status_bar_enabled"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "status_bar_thickness"

    .line 91
    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "battery_text_side"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "battery_text_100"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "status_bar_side_padding"

    .line 92
    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 93
    invoke-static {p2}, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->isNavBarKey(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 94
    :cond_2
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme$3;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;

    invoke-static {v0}, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->access$500(Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;)V

    goto :goto_0

    .line 95
    :cond_3
    invoke-static {p2}, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->isFullscreenKey(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 96
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme$3;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;

    invoke-static {v0}, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->access$200(Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;)V

    goto :goto_0

    .line 97
    :cond_4
    const-string v0, "notifications_mode"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 98
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme$3;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;->access$600(Lcom/techno/technoui/themes/icecreamsandwich/IcsTheme;Z)V

    goto :goto_0
.end method
