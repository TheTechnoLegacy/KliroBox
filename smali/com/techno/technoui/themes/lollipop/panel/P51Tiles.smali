.class public final Lcom/techno/technoui/themes/lollipop/panel/P51Tiles;
.super Ljava/lang/Object;
.source "P51Tiles.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Wifi;,
    Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Bool;,
    Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Cell;,
    Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Watch;
  }
.end annotation

.field static torch:Z

.method constructor <init>()V
  .registers 1
  .prologue
  .line 24
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method static addAll(Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/QSTileHost;)V
  .registers 3
  .prologue
  .line 28
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Wifi;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Wifi;-><init>(Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$Host;)V
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/QSTileHost;->add(Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;)V
  .line 29
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Bool;
    const-string v1, "bt"
    invoke-direct { v0, p0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Bool;-><init>(Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$Host;Ljava/lang/String;)V
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/QSTileHost;->add(Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;)V
  .line 30
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Bool;
    const-string v1, "inversion"
    invoke-direct { v0, p0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Bool;-><init>(Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$Host;Ljava/lang/String;)V
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/QSTileHost;->add(Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;)V
  .line 31
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Cell;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Cell;-><init>(Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$Host;)V
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/QSTileHost;->add(Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;)V
  .line 32
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Bool;
    const-string v1, "airplane"
    invoke-direct { v0, p0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Bool;-><init>(Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$Host;Ljava/lang/String;)V
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/QSTileHost;->add(Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;)V
  .line 33
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Bool;
    const-string v1, "rotation"
    invoke-direct { v0, p0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Bool;-><init>(Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$Host;Ljava/lang/String;)V
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/QSTileHost;->add(Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;)V
  .line 34
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Bool;
    const-string v1, "flashlight"
    invoke-direct { v0, p0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Bool;-><init>(Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$Host;Ljava/lang/String;)V
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/QSTileHost;->add(Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;)V
  .line 35
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Bool;
    const-string v1, "location"
    invoke-direct { v0, p0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Bool;-><init>(Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$Host;Ljava/lang/String;)V
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/QSTileHost;->add(Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;)V
  .line 36
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Bool;
    const-string v1, "cast"
    invoke-direct { v0, p0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Bool;-><init>(Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$Host;Ljava/lang/String;)V
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/QSTileHost;->add(Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;)V
  .line 37
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Bool;
    const-string v1, "hotspot"
    invoke-direct { v0, p0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/P51Tiles$Bool;-><init>(Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$Host;Ljava/lang/String;)V
    invoke-virtual { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/phone/QSTileHost;->add(Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;)V
  .line 38
    return-void
.end method

.method static airplane(Landroid/content/Context;)Z
  .registers 4
  .prologue
    const/4 v0, 0
  .line 98
    invoke-virtual { p0 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v1
    const-string v2, "airplane_mode_on"
    invoke-static { v1, v2, v0 }, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I
    move-result v1
    if-eqz v1, :L0
    const/4 v0, 1
  :L0
    return v0
.end method

.method static settings(Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$Host;Ljava/lang/String;)V
  .registers 3
  .prologue
  .line 94
    new-instance v0, Landroid/content/Intent;
    invoke-direct { v0, p1 }, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
    invoke-interface { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$Host;->startSettingsActivity(Landroid/content/Intent;)V
  .line 95
    return-void
.end method
