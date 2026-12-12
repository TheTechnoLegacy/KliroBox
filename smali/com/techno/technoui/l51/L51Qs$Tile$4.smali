.class Lcom/techno/technoui/l51/L51Qs$Tile$4;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnLongClickListener;
.source "L51Qs.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/l51/L51Qs$Tile;-><init>(Lcom/techno/technoui/l51/L51Qs;Landroid/content/Context;Ljava/lang/String;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$1:Lcom/techno/technoui/l51/L51Qs$Tile;

.field final synthetic val$this$0:Lcom/techno/technoui/l51/L51Qs;

.method constructor <init>(Lcom/techno/technoui/l51/L51Qs$Tile;Lcom/techno/technoui/l51/L51Qs;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 134
    iput-object p1, p0, Lcom/techno/technoui/l51/L51Qs$Tile$4;->this$1:Lcom/techno/technoui/l51/L51Qs$Tile;
    iput-object p2, p0, Lcom/techno/technoui/l51/L51Qs$Tile$4;->val$this$0:Lcom/techno/technoui/l51/L51Qs;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onLongClick(Landroid/view/View;)Z
  .registers 4
  .prologue
  .line 137
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Qs$Tile$4;->this$1:Lcom/techno/technoui/l51/L51Qs$Tile;
    iget-object v0, v0, Lcom/techno/technoui/l51/L51Qs$Tile;->this$0:Lcom/techno/technoui/l51/L51Qs;
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Qs$Tile$4;->this$1:Lcom/techno/technoui/l51/L51Qs$Tile;
    iget-object v1, v1, Lcom/techno/technoui/l51/L51Qs$Tile;->id:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/l51/L51Qs;->longClick(Ljava/lang/String;)V
  .line 138
    const/4 v0, 1
    return v0
.end method
