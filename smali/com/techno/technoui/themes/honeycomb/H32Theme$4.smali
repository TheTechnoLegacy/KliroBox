.class public Lcom/techno/technoui/themes/honeycomb/H32Theme$4;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "H32Theme.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/honeycomb/H32Theme;->attach(Landroid/accessibilityservice/AccessibilityService;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/honeycomb/H32Theme;

.method constructor <init>(Lcom/techno/technoui/themes/honeycomb/H32Theme;)V
  .registers 2
  .prologue
  .line 110
    iput-object p1, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme$4;->this$0:Lcom/techno/technoui/themes/honeycomb/H32Theme;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .prologue
  .line 113
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme$4;->this$0:Lcom/techno/technoui/themes/honeycomb/H32Theme;
    iget-object v0, v0, Lcom/techno/technoui/themes/honeycomb/H32Theme;->bar:Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;
    if-eqz v0, :L0
  .line 114
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/H32Theme$4;->this$0:Lcom/techno/technoui/themes/honeycomb/H32Theme;
    iget-object v0, v0, Lcom/techno/technoui/themes/honeycomb/H32Theme;->bar:Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/honeycomb/systembar/H32Bar;->setTriggerVisible(Z)V
  :L0
  .line 116
    return-void
.end method
