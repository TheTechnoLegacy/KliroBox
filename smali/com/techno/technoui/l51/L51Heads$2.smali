.class Lcom/techno/technoui/l51/L51Heads$2;
.super Landroid/view/ViewOutlineProvider;
.source "L51Heads.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/l51/L51Heads;->show(Landroid/service/notification/StatusBarNotification;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/l51/L51Heads;

.method constructor <init>(Lcom/techno/technoui/l51/L51Heads;)V
  .registers 2
  .prologue
  .line 182
    iput-object p1, p0, Lcom/techno/technoui/l51/L51Heads$2;->this$0:Lcom/techno/technoui/l51/L51Heads;
    invoke-direct { p0 }, Landroid/view/ViewOutlineProvider;-><init>()V
    return-void
.end method

.method public getOutline(Landroid/view/View;Landroid/graphics/Outline;)V
  .registers 8
  .prologue
  .line 185
    invoke-virtual { p1 }, Landroid/view/View;->getPaddingLeft()I
    move-result v0
    invoke-virtual { p1 }, Landroid/view/View;->getPaddingTop()I
    move-result v1
    invoke-virtual { p1 }, Landroid/view/View;->getWidth()I
    move-result v2
    invoke-virtual { p1 }, Landroid/view/View;->getPaddingRight()I
    move-result v3
    sub-int/2addr v2, v3
  .line 186
    invoke-virtual { p1 }, Landroid/view/View;->getHeight()I
    move-result v3
    invoke-virtual { p1 }, Landroid/view/View;->getPaddingBottom()I
    move-result v4
    sub-int/2addr v3, v4
  .line 185
    invoke-virtual { p2, v0, v1, v2, v3 }, Landroid/graphics/Outline;->setRect(IIII)V
  .line 187
    return-void
.end method
