.class public Lcom/techno/technoui/themes/honeycomb/notification/H32Panel$3;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.source "H32Panel.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->buildSettings()Landroid/widget/LinearLayout;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;

.method constructor <init>(Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;)V
  .registers 2
  .prologue
  .line 206
    iput-object p1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel$3;->this$0:Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/view/View;)V
  .registers 5
  .prologue
  .line 209
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel$3;->this$0:Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;
    new-instance v1, Landroid/content/Intent;
    const-string v2, "android.settings.WIFI_SETTINGS"
    invoke-direct { v1, v2 }, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->launch(Landroid/content/Intent;)V
  .line 210
    return-void
.end method
