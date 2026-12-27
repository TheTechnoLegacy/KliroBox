.class public Lcom/techno/technoui/themes/lollipop/L51Theme$2;
.super Ljava/lang/Object;
.implements Lcom/techno/technoui/themes/lollipop/navigationbar/L51NavBar$Hook;
.source "L51Theme.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/lollipop/L51Theme;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/lollipop/L51Theme;

.method constructor <init>(Lcom/techno/technoui/themes/lollipop/L51Theme;)V
  .registers 2
  .prologue
  .line 38
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/L51Theme$2;->this$0:Lcom/techno/technoui/themes/lollipop/L51Theme;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onKeyAction(I)Z
  .registers 5
  .prologue
    const/4 v0, 1
    const/4 v1, 0
  .line 41
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/L51Theme$2;->this$0:Lcom/techno/technoui/themes/lollipop/L51Theme;
    iget-object v2, v2, Lcom/techno/technoui/themes/lollipop/L51Theme;->shade:Lcom/techno/technoui/themes/lollipop/panel/P51Shade;
    if-eqz v2, :L2
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/L51Theme$2;->this$0:Lcom/techno/technoui/themes/lollipop/L51Theme;
    iget-object v2, v2, Lcom/techno/technoui/themes/lollipop/L51Theme;->shade:Lcom/techno/technoui/themes/lollipop/panel/P51Shade;
    iget-boolean v2, v2, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->added:Z
    if-eqz v2, :L2
  .line 42
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/L51Theme$2;->this$0:Lcom/techno/technoui/themes/lollipop/L51Theme;
    iget-object v2, v2, Lcom/techno/technoui/themes/lollipop/L51Theme;->shade:Lcom/techno/technoui/themes/lollipop/panel/P51Shade;
    invoke-virtual { v2 }, Lcom/techno/technoui/themes/lollipop/panel/P51Shade;->collapse()V
  .line 43
    if-ne p1, v0, :L1
  :L0
  .line 45
    return v0
  :L1
    move v0, v1
  .line 43
    goto :L0
  :L2
    move v0, v1
  .line 45
    goto :L0
.end method
