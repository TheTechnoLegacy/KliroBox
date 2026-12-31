.class public Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$1;
.super Landroid/widget/TextSwitcher;
.source "G23StatusBar.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;-><init>(Landroid/accessibilityservice/AccessibilityService;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;

.method constructor <init>(Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;Landroid/content/Context;)V
  .registers 3
  .prologue
  .line 163
    iput-object p1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$1;->this$0:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;
    invoke-direct { p0, p2 }, Landroid/widget/TextSwitcher;-><init>(Landroid/content/Context;)V
    return-void
.end method

.method protected onSizeChanged(IIII)V
  .registers 6
  .prologue
  .line 166
    invoke-super { p0, p1, p2, p3, p4 }, Landroid/widget/TextSwitcher;->onSizeChanged(IIII)V
  .line 167
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar$1;->this$0:Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/gingerbread/statusbar/G23StatusBar;->tickerReflow()V
  .line 168
    return-void
.end method
