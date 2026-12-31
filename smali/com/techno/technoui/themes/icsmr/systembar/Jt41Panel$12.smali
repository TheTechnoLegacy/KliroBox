.class Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel$12;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.source "Jt41Panel.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->link(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;

.field final synthetic val$action:Ljava/lang/String;

.method constructor <init>(Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;Ljava/lang/String;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 606
    iput-object p1, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel$12;->this$0:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;
    iput-object p2, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel$12;->val$action:Ljava/lang/String;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/view/View;)V
  .registers 4
  .prologue
  .line 609
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel$12;->this$0:Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;
    iget-object v1, p0, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel$12;->val$action:Ljava/lang/String;
    invoke-static { v0, v1 }, Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;->access$1000(Lcom/techno/technoui/themes/icsmr/systembar/Jt41Panel;Ljava/lang/String;)V
  .line 610
    return-void
.end method
