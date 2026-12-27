.class public Lcom/techno/technoui/themes/honeycomb/notification/H32Panel$2;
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
  .line 191
    iput-object p1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel$2;->this$0:Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/view/View;)V
  .catch Ljava/lang/Throwable; { :L0 .. :L3 } :L6
  .registers 7
  .prologue
    const/4 v0, 1
    const/4 v1, 0
  :L0
  .line 195
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel$2;->this$0:Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;
    iget-object v2, v2, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->status:Lcom/techno/technoui/themes/honeycomb/notification/H32Status;
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/honeycomb/notification/H32Status;->isAirplane()Z
    move-result v2
    if-nez v2, :L4
    move v2, v0
  :L1
  .line 196
    iget-object v3, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel$2;->this$0:Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;
    iget-object v3, v3, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-virtual { v3 }, Landroid/accessibilityservice/AccessibilityService;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v3
    const-string v4, "airplane_mode_on"
    if-eqz v2, :L5
  :L2
    invoke-static { v3, v4, v0 }, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
  .line 197
    new-instance v0, Landroid/content/Intent;
    const-string v1, "android.intent.action.AIRPLANE_MODE"
    invoke-direct { v0, v1 }, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
  .line 198
    const-string v1, "state"
    invoke-virtual { v0, v1, v2 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;
  .line 199
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel$2;->this$0:Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;
    iget-object v1, v1, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-virtual { v1, v0 }, Landroid/accessibilityservice/AccessibilityService;->sendBroadcast(Landroid/content/Intent;)V
  .line 200
    check-cast p1, Landroid/view/ViewGroup;
    const/4 v0, 2
    invoke-virtual { p1, v0 }, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/Switch;
    invoke-virtual { v0, v2 }, Landroid/widget/Switch;->setChecked(Z)V
  :L3
  .line 204
    return-void
  :L4
    move v2, v1
  .line 195
    goto :L1
  :L5
    move v0, v1
  .line 196
    goto :L2
  :L6
  .line 201
    move-exception v0
  .line 202
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel$2;->this$0:Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;
    new-instance v1, Landroid/content/Intent;
    const-string v2, "android.settings.AIRPLANE_MODE_SETTINGS"
    invoke-direct { v1, v2 }, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->launch(Landroid/content/Intent;)V
    goto :L3
.end method
