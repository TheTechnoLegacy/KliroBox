.class public final Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$TileRecord;
.super Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$Record;
.source "QSPanel.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 26
  name = "TileRecord"
.end annotation

.field col:I

.field row:I

.field scanState:Z

.field tile:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile",
      "<*>;"
    }
  .end annotation
.end field

.field tileView:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTileView;

.method private constructor <init>()V
  .registers 2
  .prologue
  .line 542
    const/4 v0, 0
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$Record;-><init>(Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$1;)V
    return-void
.end method

.method synthetic constructor <init>(Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$1;)V
  .registers 2
  .prologue
  .line 542
    invoke-direct { p0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$TileRecord;-><init>()V
    return-void
.end method
