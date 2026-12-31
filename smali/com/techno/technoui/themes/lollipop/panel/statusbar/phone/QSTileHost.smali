.class public Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/QSTileHost;
.super Ljava/lang/Object;
.implements Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$Host;
.source "QSTileHost.java"

.field private callback:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$Host$Callback;

.field public collapse:Ljava/lang/Runnable;

.field private final context:Landroid/content/Context;

.field private final looper:Landroid/os/Looper;

.field private final starter:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/ActivityStarter;

.field private final tiles:Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/ArrayList",
      "<",
      "Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile",
      "<*>;>;"
    }
  .end annotation
.end field

.method public constructor <init>(Landroid/content/Context;Landroid/os/Looper;Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/ActivityStarter;)V
  .registers 5
  .prologue
  .line 14
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 12
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/QSTileHost;->tiles:Ljava/util/ArrayList;
  .line 14
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/QSTileHost;->context:Landroid/content/Context;
    iput-object p2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/QSTileHost;->looper:Landroid/os/Looper;
    iput-object p3, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/QSTileHost;->starter:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/ActivityStarter;
    return-void
.end method

.method public add(Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile",
      "<*>;)V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 15
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/QSTileHost;->tiles:Ljava/util/ArrayList;
    invoke-virtual { v0, p1 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    return-void
.end method

.method public changed()V
  .registers 2
  .prologue
  .line 16
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/QSTileHost;->callback:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$Host$Callback;
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/QSTileHost;->callback:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$Host$Callback;
    invoke-interface { v0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$Host$Callback;->onTilesChanged()V
  :L0
    return-void
.end method

.method public collapsePanels()V
  .registers 2
  .prologue
  .line 19
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/QSTileHost;->collapse:Ljava/lang/Runnable;
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/QSTileHost;->collapse:Ljava/lang/Runnable;
    invoke-interface { v0 }, Ljava/lang/Runnable;->run()V
  :L0
    return-void
.end method

.method public getContext()Landroid/content/Context;
  .registers 2
  .prologue
  .line 21
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/QSTileHost;->context:Landroid/content/Context;
    return-object v0
.end method

.method public getLooper()Landroid/os/Looper;
  .registers 2
  .prologue
  .line 20
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/QSTileHost;->looper:Landroid/os/Looper;
    return-object v0
.end method

.method public getTiles()Ljava/util/Collection;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/Collection",
      "<",
      "Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile",
      "<*>;>;"
    }
  .end annotation
  .registers 2
  .prologue
  .line 22
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/QSTileHost;->tiles:Ljava/util/ArrayList;
    return-object v0
.end method

.method public setCallback(Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$Host$Callback;)V
  .registers 2
  .prologue
  .line 23
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/QSTileHost;->callback:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$Host$Callback;
    return-void
.end method

.method public startSettingsActivity(Landroid/content/Intent;)V
  .registers 4
  .prologue
  .line 17
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/QSTileHost;->starter:Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/ActivityStarter;
    const/4 v1, 1
    invoke-interface { v0, p1, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/ActivityStarter;->startActivity(Landroid/content/Intent;Z)V
    return-void
.end method

.method public warn(Ljava/lang/String;Ljava/lang/Throwable;)V
  .registers 4
  .prologue
  .line 18
    const-string v0, "p51qs"
    invoke-static { v0, p1, p2 }, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    return-void
.end method
