.class Lcom/techno/technoui/l51/L51Shade$2;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.source "L51Shade.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/l51/L51Shade;-><init>(Landroid/accessibilityservice/AccessibilityService;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/l51/L51Shade;

.method constructor <init>(Lcom/techno/technoui/l51/L51Shade;)V
  .registers 2
  .prologue
  .line 198
    iput-object p1, p0, Lcom/techno/technoui/l51/L51Shade$2;->this$0:Lcom/techno/technoui/l51/L51Shade;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/view/View;)V
  .registers 4
  .prologue
  .line 201
    iget-object v1, p0, Lcom/techno/technoui/l51/L51Shade$2;->this$0:Lcom/techno/technoui/l51/L51Shade;
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Shade$2;->this$0:Lcom/techno/technoui/l51/L51Shade;
    iget-boolean v0, v0, Lcom/techno/technoui/l51/L51Shade;->qsExpanded:Z
    if-nez v0, :L1
    const/4 v0, 1
  :L0
    invoke-virtual { v1, v0 }, Lcom/techno/technoui/l51/L51Shade;->setQsExpanded(Z)V
  .line 202
    return-void
  :L1
  .line 201
    const/4 v0, 0
    goto :L0
.end method
