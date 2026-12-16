.class Lcom/techno/technoui/rc/RcStyle$4$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "RcStyle.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/rc/RcStyle$4;->run()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/rc/RcStyle$4;

.field final synthetic val$fb:Landroid/graphics/Bitmap;

.field final synthetic val$it:Lcom/techno/technoui/rc/RcItem;

.method constructor <init>(Lcom/techno/technoui/rc/RcStyle$4;Lcom/techno/technoui/rc/RcItem;Landroid/graphics/Bitmap;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 4
  .prologue
  .line 288
    iput-object p1, p0, Lcom/techno/technoui/rc/RcStyle$4$1;->this$0:Lcom/techno/technoui/rc/RcStyle$4;
    iput-object p2, p0, Lcom/techno/technoui/rc/RcStyle$4$1;->val$it:Lcom/techno/technoui/rc/RcItem;
    iput-object p3, p0, Lcom/techno/technoui/rc/RcStyle$4$1;->val$fb:Landroid/graphics/Bitmap;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 4
  .prologue
  .line 291
    iget-object v0, p0, Lcom/techno/technoui/rc/RcStyle$4$1;->this$0:Lcom/techno/technoui/rc/RcStyle$4;
    iget v0, v0, Lcom/techno/technoui/rc/RcStyle$4;->val$g:I
    sget v1, Lcom/techno/technoui/rc/RcStyle;->gen:I
    if-ne v0, v1, :L0
  .line 292
    iget-object v0, p0, Lcom/techno/technoui/rc/RcStyle$4$1;->this$0:Lcom/techno/technoui/rc/RcStyle$4;
    iget-object v0, v0, Lcom/techno/technoui/rc/RcStyle$4;->val$panel:Lcom/techno/technoui/rc/RcStyle$Panel;
    iget-object v1, p0, Lcom/techno/technoui/rc/RcStyle$4$1;->val$it:Lcom/techno/technoui/rc/RcItem;
    iget-object v2, p0, Lcom/techno/technoui/rc/RcStyle$4$1;->val$fb:Landroid/graphics/Bitmap;
    invoke-interface { v0, v1, v2 }, Lcom/techno/technoui/rc/RcStyle$Panel;->thumb(Lcom/techno/technoui/rc/RcItem;Landroid/graphics/Bitmap;)V
  :L0
  .line 294
    return-void
.end method
