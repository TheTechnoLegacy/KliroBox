.class public Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper$ViewScaler;
.super Ljava/lang/Object;
.source "ExpandHelper.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 2
  name = "ViewScaler"
.end annotation

.field mView:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;

.field final synthetic this$0:Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;

.method public constructor <init>(Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;)V
  .registers 2
  .prologue
  .line 144
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper$ViewScaler;->this$0:Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public getHeight()F
  .registers 2
  .prologue
  .line 154
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper$ViewScaler;->mView:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->getActualHeight()I
    move-result v0
    int-to-float v0, v0
    return v0
.end method

.method public getNaturalHeight(I)I
  .registers 3
  .prologue
  .line 157
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper$ViewScaler;->mView:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->getMaxHeight()I
    move-result v0
    invoke-static { p1, v0 }, Ljava/lang/Math;->min(II)I
    move-result v0
    return v0
.end method

.method public setHeight(F)V
  .registers 4
  .prologue
  .line 150
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper$ViewScaler;->mView:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;
    float-to-int v1, p1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;->setActualHeight(I)V
  .line 151
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper$ViewScaler;->this$0:Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;
    invoke-static { v0, p1 }, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;->access$302(Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;F)F
  .line 152
    return-void
.end method

.method public setView(Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;)V
  .registers 2
  .prologue
  .line 146
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper$ViewScaler;->mView:Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;
  .line 147
    return-void
.end method
