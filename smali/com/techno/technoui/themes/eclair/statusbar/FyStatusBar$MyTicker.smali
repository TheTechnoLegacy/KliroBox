.class final Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar$MyTicker;
.super Lcom/techno/technoui/themes/eclair/statusbar/Ticker;
.source "FyStatusBar.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 18
  name = "MyTicker"
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;

.method constructor <init>(Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;Landroid/widget/ImageSwitcher;Lcom/techno/technoui/themes/eclair/statusbar/TickerView;)V
  .registers 4
  .prologue
  .line 273
    iput-object p1, p0, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar$MyTicker;->this$0:Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;
  .line 274
    invoke-direct { p0, p2, p3 }, Lcom/techno/technoui/themes/eclair/statusbar/Ticker;-><init>(Landroid/widget/ImageSwitcher;Landroid/widget/TextSwitcher;)V
  .line 275
    return-void
.end method

.method tickerDone()V
  .registers 4
  .prologue
  .line 291
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar$MyTicker;->this$0:Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;
    invoke-static { v0 }, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->access$100(Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;)Landroid/widget/LinearLayout;
    move-result-object v0
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->setVisibility(I)V
  .line 292
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar$MyTicker;->this$0:Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;
    invoke-static { v0 }, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->access$200(Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;)Landroid/widget/LinearLayout;
    move-result-object v0
    const/16 v1, 8
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->setVisibility(I)V
  .line 293
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar$MyTicker;->this$0:Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;
    invoke-static { v0 }, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->access$100(Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;)Landroid/widget/LinearLayout;
    move-result-object v0
    invoke-static { }, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->access$700()Landroid/view/animation/Animation;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->startAnimation(Landroid/view/animation/Animation;)V
  .line 294
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar$MyTicker;->this$0:Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;
    invoke-static { v0 }, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->access$200(Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;)Landroid/widget/LinearLayout;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar$MyTicker;->this$0:Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;
    invoke-static { }, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->access$800()Landroid/view/animation/Animation;
    move-result-object v2
    invoke-static { v1, v2 }, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->access$900(Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;Landroid/view/animation/Animation;)Landroid/view/animation/Animation;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->startAnimation(Landroid/view/animation/Animation;)V
  .line 295
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar$MyTicker;->this$0:Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;
    invoke-static { v0 }, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->access$500(Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;)Z
    move-result v0
    if-eqz v0, :L0
  .line 296
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar$MyTicker;->this$0:Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;
    const/4 v1, 1
    invoke-static { }, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->access$700()Landroid/view/animation/Animation;
    move-result-object v2
    invoke-static { v0, v1, v2 }, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->access$600(Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;ZLandroid/view/animation/Animation;)V
  :L0
  .line 298
    return-void
.end method

.method tickerHalting()V
  .registers 4
  .prologue
  .line 302
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar$MyTicker;->this$0:Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;
    invoke-static { v0 }, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->access$100(Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;)Landroid/widget/LinearLayout;
    move-result-object v0
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->setVisibility(I)V
  .line 303
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar$MyTicker;->this$0:Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;
    invoke-static { v0 }, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->access$200(Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;)Landroid/widget/LinearLayout;
    move-result-object v0
    const/16 v1, 8
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->setVisibility(I)V
  .line 304
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar$MyTicker;->this$0:Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;
    invoke-static { v0 }, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->access$100(Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;)Landroid/widget/LinearLayout;
    move-result-object v0
    invoke-static { }, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->access$1000()Landroid/view/animation/Animation;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->startAnimation(Landroid/view/animation/Animation;)V
  .line 305
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar$MyTicker;->this$0:Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;
    invoke-static { v0 }, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->access$200(Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;)Landroid/widget/LinearLayout;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar$MyTicker;->this$0:Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;
    invoke-static { }, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->access$1100()Landroid/view/animation/Animation;
    move-result-object v2
    invoke-static { v1, v2 }, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->access$900(Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;Landroid/view/animation/Animation;)Landroid/view/animation/Animation;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->startAnimation(Landroid/view/animation/Animation;)V
  .line 306
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar$MyTicker;->this$0:Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;
    invoke-static { v0 }, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->access$500(Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;)Z
    move-result v0
    if-eqz v0, :L0
  .line 307
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar$MyTicker;->this$0:Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;
    const/4 v1, 1
    invoke-static { }, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->access$1000()Landroid/view/animation/Animation;
    move-result-object v2
    invoke-static { v0, v1, v2 }, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->access$600(Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;ZLandroid/view/animation/Animation;)V
  :L0
  .line 309
    return-void
.end method

.method tickerStarting()V
  .registers 4
  .prologue
    const/4 v2, 0
  .line 279
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar$MyTicker;->this$0:Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;
    const/4 v1, 1
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->access$002(Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;Z)Z
  .line 280
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar$MyTicker;->this$0:Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;
    invoke-static { v0 }, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->access$100(Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;)Landroid/widget/LinearLayout;
    move-result-object v0
    const/16 v1, 8
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->setVisibility(I)V
  .line 281
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar$MyTicker;->this$0:Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;
    invoke-static { v0 }, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->access$200(Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;)Landroid/widget/LinearLayout;
    move-result-object v0
    invoke-virtual { v0, v2 }, Landroid/widget/LinearLayout;->setVisibility(I)V
  .line 282
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar$MyTicker;->this$0:Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;
    invoke-static { v0 }, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->access$200(Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;)Landroid/widget/LinearLayout;
    move-result-object v0
    invoke-static { }, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->access$300()Landroid/view/animation/Animation;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->startAnimation(Landroid/view/animation/Animation;)V
  .line 283
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar$MyTicker;->this$0:Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;
    invoke-static { v0 }, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->access$100(Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;)Landroid/widget/LinearLayout;
    move-result-object v0
    invoke-static { }, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->access$400()Landroid/view/animation/Animation;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->startAnimation(Landroid/view/animation/Animation;)V
  .line 284
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar$MyTicker;->this$0:Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;
    invoke-static { v0 }, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->access$500(Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;)Z
    move-result v0
    if-eqz v0, :L0
  .line 285
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar$MyTicker;->this$0:Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;
    invoke-static { }, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->access$400()Landroid/view/animation/Animation;
    move-result-object v1
    invoke-static { v0, v2, v1 }, Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;->access$600(Lcom/techno/technoui/themes/eclair/statusbar/FyStatusBar;ZLandroid/view/animation/Animation;)V
  :L0
  .line 287
    return-void
.end method
