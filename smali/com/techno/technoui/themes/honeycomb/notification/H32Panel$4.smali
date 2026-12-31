.class public Lcom/techno/technoui/themes/honeycomb/notification/H32Panel$4;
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
  .line 218
    iput-object p1, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel$4;->this$0:Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/view/View;)V
  .catch Ljava/lang/Throwable; { :L0 .. :L3 } :L6
  .registers 7
  .prologue
    const/4 v1, 0
    const/4 v0, 1
  :L0
  .line 222
    iget-object v2, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel$4;->this$0:Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;
    iget-object v2, v2, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-virtual { v2 }, Landroid/accessibilityservice/AccessibilityService;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v2
    const-string v3, "accelerometer_rotation"
    const/4 v4, 1
    invoke-static { v2, v3, v4 }, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I
    move-result v2
    if-nez v2, :L4
    move v2, v0
  :L1
  .line 223
    iget-object v3, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel$4;->this$0:Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;
    iget-object v3, v3, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-virtual { v3 }, Landroid/accessibilityservice/AccessibilityService;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v3
    const-string v4, "accelerometer_rotation"
    if-eqz v2, :L5
  :L2
    invoke-static { v3, v4, v0 }, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
  .line 224
    check-cast p1, Landroid/view/ViewGroup;
    const/4 v0, 2
    invoke-virtual { p1, v0 }, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/Switch;
    invoke-virtual { v0, v2 }, Landroid/widget/Switch;->setChecked(Z)V
  :L3
  .line 228
    return-void
  :L4
    move v2, v1
  .line 222
    goto :L1
  :L5
    move v0, v1
  .line 223
    goto :L2
  :L6
  .line 225
    move-exception v0
  .line 226
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel$4;->this$0:Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;
    new-instance v1, Landroid/content/Intent;
    const-string v2, "android.settings.DISPLAY_SETTINGS"
    invoke-direct { v1, v2 }, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/honeycomb/notification/H32Panel;->launch(Landroid/content/Intent;)V
    goto :L3
.end method
