.class Lcom/techno/technoui/h32/H32Panel$1;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.source "H32Panel.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/h32/H32Panel;-><init>(Landroid/accessibilityservice/AccessibilityService;Lcom/techno/technoui/h32/H32Status;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/h32/H32Panel;

.method constructor <init>(Lcom/techno/technoui/h32/H32Panel;)V
  .registers 2
  .prologue
  .line 160
    iput-object p1, p0, Lcom/techno/technoui/h32/H32Panel$1;->this$0:Lcom/techno/technoui/h32/H32Panel;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/view/View;)V
  .registers 3
  .prologue
  .line 163
    iget-object v0, p0, Lcom/techno/technoui/h32/H32Panel$1;->this$0:Lcom/techno/technoui/h32/H32Panel;
    invoke-virtual { v0 }, Lcom/techno/technoui/h32/H32Panel;->swapPanels()V
  .line 164
    return-void
.end method
