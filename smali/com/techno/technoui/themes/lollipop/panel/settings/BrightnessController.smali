.class public Lcom/techno/technoui/themes/lollipop/panel/settings/BrightnessController;
.super Ljava/lang/Object;
.implements Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider$Listener;
.source "BrightnessController.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/techno/technoui/themes/lollipop/panel/settings/BrightnessController$Delegate;
  }
.end annotation

.field public static delegate:Lcom/techno/technoui/themes/lollipop/panel/settings/BrightnessController$Delegate;

.field private final slider:Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;

.method public constructor <init>(Landroid/content/Context;Landroid/widget/ImageView;Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;)V
  .registers 5
  .prologue
  .line 14
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    iput-object p3, p0, Lcom/techno/technoui/themes/lollipop/panel/settings/BrightnessController;->slider:Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;
    invoke-virtual { p3, p0 }, Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;->setOnChangedListener(Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider$Listener;)V
    sget-object v0, Lcom/techno/technoui/themes/lollipop/panel/settings/BrightnessController;->delegate:Lcom/techno/technoui/themes/lollipop/panel/settings/BrightnessController$Delegate;
    if-eqz v0, :L0
    sget-object v0, Lcom/techno/technoui/themes/lollipop/panel/settings/BrightnessController;->delegate:Lcom/techno/technoui/themes/lollipop/panel/settings/BrightnessController$Delegate;
    invoke-interface { v0, p2, p3 }, Lcom/techno/technoui/themes/lollipop/panel/settings/BrightnessController$Delegate;->init(Landroid/widget/ImageView;Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;)V
  :L0
    return-void
.end method

.method public onChanged(Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;ZZI)V
  .registers 6
  .prologue
  .line 18
    sget-object v0, Lcom/techno/technoui/themes/lollipop/panel/settings/BrightnessController;->delegate:Lcom/techno/technoui/themes/lollipop/panel/settings/BrightnessController$Delegate;
    if-eqz v0, :L0
    sget-object v0, Lcom/techno/technoui/themes/lollipop/panel/settings/BrightnessController;->delegate:Lcom/techno/technoui/themes/lollipop/panel/settings/BrightnessController$Delegate;
    invoke-interface { v0, p2, p3, p4 }, Lcom/techno/technoui/themes/lollipop/panel/settings/BrightnessController$Delegate;->changed(ZZI)V
  :L0
    return-void
.end method

.method public onInit(Lcom/techno/technoui/themes/lollipop/panel/settings/ToggleSlider;)V
  .registers 2
  .prologue
  .line 15
    return-void
.end method

.method public registerCallbacks()V
  .registers 3
  .prologue
  .line 16
    sget-object v0, Lcom/techno/technoui/themes/lollipop/panel/settings/BrightnessController;->delegate:Lcom/techno/technoui/themes/lollipop/panel/settings/BrightnessController$Delegate;
    if-eqz v0, :L0
    sget-object v0, Lcom/techno/technoui/themes/lollipop/panel/settings/BrightnessController;->delegate:Lcom/techno/technoui/themes/lollipop/panel/settings/BrightnessController$Delegate;
    const/4 v1, 1
    invoke-interface { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/settings/BrightnessController$Delegate;->listen(Z)V
  :L0
    return-void
.end method

.method public unregisterCallbacks()V
  .registers 3
  .prologue
  .line 17
    sget-object v0, Lcom/techno/technoui/themes/lollipop/panel/settings/BrightnessController;->delegate:Lcom/techno/technoui/themes/lollipop/panel/settings/BrightnessController$Delegate;
    if-eqz v0, :L0
    sget-object v0, Lcom/techno/technoui/themes/lollipop/panel/settings/BrightnessController;->delegate:Lcom/techno/technoui/themes/lollipop/panel/settings/BrightnessController$Delegate;
    const/4 v1, 0
    invoke-interface { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/settings/BrightnessController$Delegate;->listen(Z)V
  :L0
    return-void
.end method
