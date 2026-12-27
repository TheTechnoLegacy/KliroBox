.class public Lcom/techno/technoui/themes/lollipop/panel/P51Shade$3;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "P51Shade.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/lollipop/panel/P51Shade;-><init>(Landroid/accessibilityservice/AccessibilityService;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/lollipop/panel/P51Shade;

.method constructor <init>(Lcom/techno/technoui/themes/lollipop/panel/P51Shade;)V
  .registers 2
  .prologue
  .line 128
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade$3;->this$0:Lcom/techno/technoui/themes/lollipop/panel/P51Shade;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 2
  .prologue
  .line 131
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade$3;->this$0:Lcom/techno/technoui/themes/lollipop/panel/P51Shade;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->collapse()V
  .line 132
    return-void
.end method
