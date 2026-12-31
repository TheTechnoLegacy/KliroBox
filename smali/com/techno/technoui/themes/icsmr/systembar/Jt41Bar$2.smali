.class Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$2;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.source "Jt41Bar.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->key(Landroid/widget/LinearLayout;Ljava/lang/String;I)Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$Key;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;

.field final synthetic val$action:I

.method constructor <init>(Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 283
    iput-object p1, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$2;->this$0:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;
    iput p2, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$2;->val$action:I
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/view/View;)V
  .registers 4
  .prologue
  .line 286
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$2;->this$0:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;
    invoke-static { v0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->access$200(Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;)Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$Host;
    move-result-object v0
    iget v1, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$2;->val$action:I
    invoke-interface { v0, v1 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$Host;->interceptKey(I)Z
    move-result v0
    if-nez v0, :L0
  .line 287
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$2;->this$0:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;
    invoke-static { v0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->access$000(Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;)Landroid/accessibilityservice/AccessibilityService;
    move-result-object v0
    iget v1, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$2;->val$action:I
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/common/recents/Rc;->perform(Landroid/accessibilityservice/AccessibilityService;I)Z
  :L0
  .line 289
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$2;->this$0:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;
    invoke-static { v0 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;->access$200(Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar;)Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$Host;
    move-result-object v0
    iget v1, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$2;->val$action:I
    invoke-interface { v0, v1 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Bar$Host;->onKeyUsed(I)V
  .line 290
    return-void
.end method
