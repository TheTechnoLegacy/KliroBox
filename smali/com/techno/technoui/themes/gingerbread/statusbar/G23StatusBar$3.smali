.class public Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$3;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "G23StatusBar.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;

.method constructor <init>(Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;)V
  .registers 2
  .prologue
  .line 817
    iput-object p1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$3;->this$0:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 5
  .prologue
    const/4 v3, 0
  :L0
  .line 820
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$3;->this$0:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;
    iget-object v0, v0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->segments:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    if-lez v0, :L3
  .line 821
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$3;->this$0:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;
    iget-object v0, v0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->segments:Ljava/util/ArrayList;
    invoke-virtual { v0, v3 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$Segment;
  .line 822
    iget-boolean v1, v0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$Segment;->first:Z
    if-eqz v1, :L1
  .line 823
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$3;->this$0:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;
    iget-object v1, v1, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->tickerIcon:Landroid/widget/ImageSwitcher;
    iget-object v2, v0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$Segment;->icon:Landroid/graphics/drawable/Drawable;
    invoke-virtual { v1, v2 }, Landroid/widget/ImageSwitcher;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
  :L1
  .line 825
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$Segment;->advance()Ljava/lang/CharSequence;
    move-result-object v0
  .line 826
    if-nez v0, :L2
  .line 827
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$3;->this$0:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;
    iget-object v0, v0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->segments:Ljava/util/ArrayList;
    invoke-virtual { v0, v3 }, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;
    goto :L0
  :L2
  .line 830
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$3;->this$0:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;
    iget-object v1, v1, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->tickerText:Landroid/widget/TextSwitcher;
    invoke-virtual { v1, v0 }, Landroid/widget/TextSwitcher;->setText(Ljava/lang/CharSequence;)V
  .line 831
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$3;->this$0:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;
    iget-object v0, v0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->handler:Landroid/os/Handler;
    const-wide/16 v2, 3000
    invoke-virtual { v0, p0, v2, v3 }, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
  :L3
  .line 834
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$3;->this$0:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;
    iget-object v0, v0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->segments:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    if-nez v0, :L4
  .line 835
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$3;->this$0:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->tickerDone()V
  :L4
  .line 837
    return-void
.end method
