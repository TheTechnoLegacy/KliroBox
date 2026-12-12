.class Lcom/techno/technoui/l51/L51Theme$2;
.super Ljava/lang/Object;
.implements Lcom/techno/technoui/l51/L51NavBar$Hook;
.source "L51Theme.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/l51/L51Theme;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/l51/L51Theme;

.method constructor <init>(Lcom/techno/technoui/l51/L51Theme;)V
  .registers 2
  .prologue
  .line 41
    iput-object p1, p0, Lcom/techno/technoui/l51/L51Theme$2;->this$0:Lcom/techno/technoui/l51/L51Theme;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onKeyAction(I)Z
  .registers 5
  .prologue
    const/4 v0, 1
    const/4 v1, 0
  .line 44
    iget-object v2, p0, Lcom/techno/technoui/l51/L51Theme$2;->this$0:Lcom/techno/technoui/l51/L51Theme;
    iget-object v2, v2, Lcom/techno/technoui/l51/L51Theme;->shade:Lcom/techno/technoui/l51/L51Shade;
    if-eqz v2, :L2
    iget-object v2, p0, Lcom/techno/technoui/l51/L51Theme$2;->this$0:Lcom/techno/technoui/l51/L51Theme;
    iget-object v2, v2, Lcom/techno/technoui/l51/L51Theme;->shade:Lcom/techno/technoui/l51/L51Shade;
    iget-boolean v2, v2, Lcom/techno/technoui/l51/L51Shade;->added:Z
    if-eqz v2, :L2
  .line 45
    iget-object v2, p0, Lcom/techno/technoui/l51/L51Theme$2;->this$0:Lcom/techno/technoui/l51/L51Theme;
    iget-object v2, v2, Lcom/techno/technoui/l51/L51Theme;->shade:Lcom/techno/technoui/l51/L51Shade;
    invoke-virtual { v2 }, Lcom/techno/technoui/l51/L51Shade;->collapse()V
  .line 46
    if-ne p1, v0, :L1
  :L0
  .line 48
    return v0
  :L1
    move v0, v1
  .line 46
    goto :L0
  :L2
    move v0, v1
  .line 48
    goto :L0
.end method
