.class public Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Watch$2;
.super Landroid/database/ContentObserver;
.source "P51Tiles.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Watch;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Watch;

.method constructor <init>(Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Watch;Landroid/os/Handler;)V
  .registers 3
  .prologue
  .line 51
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Watch$2;->this$0:Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Watch;
    invoke-direct { p0, p2 }, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V
    return-void
.end method

.method public onChange(Z)V
  .registers 3
  .prologue
  .line 54
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Watch$2;->this$0:Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Watch;
    iget-object v0, v0, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Watch;->changed:Ljava/lang/Runnable;
    invoke-interface { v0 }, Ljava/lang/Runnable;->run()V
  .line 55
    return-void
.end method
