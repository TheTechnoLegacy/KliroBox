.class public Lcom/techno/technoui/themes/lollipop/panel/P51Shade$Brightness$1;
.super Landroid/database/ContentObserver;
.source "P51Shade.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/lollipop/panel/P51Shade$Brightness;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$1:Lcom/techno/technoui/themes/lollipop/panel/P51Shade$Brightness;

.method constructor <init>(Lcom/techno/technoui/themes/lollipop/panel/P51Shade$Brightness;Landroid/os/Handler;)V
  .registers 3
  .prologue
  .line 186
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade$Brightness$1;->this$1:Lcom/techno/technoui/themes/lollipop/panel/P51Shade$Brightness;
    invoke-direct { p0, p2 }, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V
    return-void
.end method

.method public onChange(Z)V
  .registers 3
  .prologue
  .line 189
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Shade$Brightness$1;->this$1:Lcom/techno/technoui/themes/lollipop/panel/P51Shade$Brightness;
    invoke-static { v0 }, Lcom/techno/technoui/themes/lollipop/panel/P51Shade$Brightness;->access$800(Lcom/techno/technoui/themes/lollipop/panel/P51Shade$Brightness;)V
  .line 190
    return-void
.end method
