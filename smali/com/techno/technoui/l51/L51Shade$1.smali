.class Lcom/techno/technoui/l51/L51Shade$1;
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
  .line 114
    iput-object p1, p0, Lcom/techno/technoui/l51/L51Shade$1;->this$0:Lcom/techno/technoui/l51/L51Shade;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/view/View;)V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L2
  .registers 5
  :L0
  .prologue
  .line 118
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Shade$1;->this$0:Lcom/techno/technoui/l51/L51Shade;
    iget-object v0, v0, Lcom/techno/technoui/l51/L51Shade;->svc:Landroid/accessibilityservice/AccessibilityService;
    new-instance v1, Landroid/content/Intent;
    const-string v2, "android.settings.SETTINGS"
    invoke-direct { v1, v2 }, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
    const/high16 v2, 0x10000000
    invoke-virtual { v1, v2 }, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/accessibilityservice/AccessibilityService;->startActivity(Landroid/content/Intent;)V
  :L1
  .line 122
    iget-object v0, p0, Lcom/techno/technoui/l51/L51Shade$1;->this$0:Lcom/techno/technoui/l51/L51Shade;
    invoke-virtual { v0 }, Lcom/techno/technoui/l51/L51Shade;->collapse()V
  .line 123
    return-void
  :L2
  .line 119
    move-exception v0
    goto :L1
.end method
