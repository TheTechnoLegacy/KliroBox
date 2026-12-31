.class Lcom/techno/technoui/themes/eclair/statusbar/Ticker$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "Ticker.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/eclair/statusbar/Ticker;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/eclair/statusbar/Ticker;

.method constructor <init>(Lcom/techno/technoui/themes/eclair/statusbar/Ticker;)V
  .registers 2
  .prologue
  .line 175
    iput-object p1, p0, Lcom/techno/technoui/themes/eclair/statusbar/Ticker$1;->this$0:Lcom/techno/technoui/themes/eclair/statusbar/Ticker;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 5
  .prologue
    const/4 v3, 0
  :L0
  .line 178
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/Ticker$1;->this$0:Lcom/techno/technoui/themes/eclair/statusbar/Ticker;
    invoke-static { v0 }, Lcom/techno/technoui/themes/eclair/statusbar/Ticker;->access$200(Lcom/techno/technoui/themes/eclair/statusbar/Ticker;)Ljava/util/ArrayList;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    if-lez v0, :L3
  .line 179
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/Ticker$1;->this$0:Lcom/techno/technoui/themes/eclair/statusbar/Ticker;
    invoke-static { v0 }, Lcom/techno/technoui/themes/eclair/statusbar/Ticker;->access$200(Lcom/techno/technoui/themes/eclair/statusbar/Ticker;)Ljava/util/ArrayList;
    move-result-object v0
    invoke-virtual { v0, v3 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/eclair/statusbar/Ticker$Segment;
  .line 181
    iget-boolean v1, v0, Lcom/techno/technoui/themes/eclair/statusbar/Ticker$Segment;->first:Z
    if-eqz v1, :L1
  .line 185
    iget-object v1, p0, Lcom/techno/technoui/themes/eclair/statusbar/Ticker$1;->this$0:Lcom/techno/technoui/themes/eclair/statusbar/Ticker;
    invoke-static { v1 }, Lcom/techno/technoui/themes/eclair/statusbar/Ticker;->access$300(Lcom/techno/technoui/themes/eclair/statusbar/Ticker;)Landroid/widget/ImageSwitcher;
    move-result-object v1
    iget-object v2, v0, Lcom/techno/technoui/themes/eclair/statusbar/Ticker$Segment;->icon:Landroid/graphics/drawable/Drawable;
    invoke-virtual { v1, v2 }, Landroid/widget/ImageSwitcher;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
  :L1
  .line 187
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/eclair/statusbar/Ticker$Segment;->advance()Ljava/lang/CharSequence;
    move-result-object v0
  .line 188
    if-nez v0, :L2
  .line 189
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/Ticker$1;->this$0:Lcom/techno/technoui/themes/eclair/statusbar/Ticker;
    invoke-static { v0 }, Lcom/techno/technoui/themes/eclair/statusbar/Ticker;->access$200(Lcom/techno/technoui/themes/eclair/statusbar/Ticker;)Ljava/util/ArrayList;
    move-result-object v0
    invoke-virtual { v0, v3 }, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;
    goto :L0
  :L2
  .line 192
    iget-object v1, p0, Lcom/techno/technoui/themes/eclair/statusbar/Ticker$1;->this$0:Lcom/techno/technoui/themes/eclair/statusbar/Ticker;
    invoke-static { v1 }, Lcom/techno/technoui/themes/eclair/statusbar/Ticker;->access$000(Lcom/techno/technoui/themes/eclair/statusbar/Ticker;)Landroid/widget/TextSwitcher;
    move-result-object v1
    invoke-virtual { v1, v0 }, Landroid/widget/TextSwitcher;->setText(Ljava/lang/CharSequence;)V
  .line 194
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/Ticker$1;->this$0:Lcom/techno/technoui/themes/eclair/statusbar/Ticker;
    invoke-static { v0 }, Lcom/techno/technoui/themes/eclair/statusbar/Ticker;->access$400(Lcom/techno/technoui/themes/eclair/statusbar/Ticker;)V
  :L3
  .line 197
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/Ticker$1;->this$0:Lcom/techno/technoui/themes/eclair/statusbar/Ticker;
    invoke-static { v0 }, Lcom/techno/technoui/themes/eclair/statusbar/Ticker;->access$200(Lcom/techno/technoui/themes/eclair/statusbar/Ticker;)Ljava/util/ArrayList;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    if-nez v0, :L4
  .line 198
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/Ticker$1;->this$0:Lcom/techno/technoui/themes/eclair/statusbar/Ticker;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/eclair/statusbar/Ticker;->tickerDone()V
  :L4
  .line 200
    return-void
.end method
