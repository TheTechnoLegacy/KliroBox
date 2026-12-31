.class public Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$TransientTextManager$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "KeyguardStatusViewManager40.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$TransientTextManager;->post(Ljava/lang/CharSequence;IJ)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$1:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$TransientTextManager;

.field final synthetic val$data:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$TransientTextManager$Data;

.method constructor <init>(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$TransientTextManager;Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$TransientTextManager$Data;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 131
    iput-object p1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$TransientTextManager$1;->this$1:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$TransientTextManager;
    iput-object p2, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$TransientTextManager$1;->val$data:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$TransientTextManager$Data;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 5
  .prologue
    const/4 v3, 0
  .line 133
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$TransientTextManager$1;->this$1:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$TransientTextManager;
    invoke-static { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$TransientTextManager;->access$000(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$TransientTextManager;)Ljava/util/ArrayList;
    move-result-object v0
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$TransientTextManager$1;->val$data:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$TransientTextManager$Data;
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z
  .line 134
    iget-object v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$TransientTextManager$1;->this$1:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$TransientTextManager;
    invoke-static { v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$TransientTextManager;->access$000(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$TransientTextManager;)Ljava/util/ArrayList;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    add-int/lit8 v0, v0, -1
  .line 137
    if-lez v0, :L1
  .line 138
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$TransientTextManager$1;->this$1:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$TransientTextManager;
    invoke-static { v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$TransientTextManager;->access$000(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$TransientTextManager;)Ljava/util/ArrayList;
    move-result-object v1
    invoke-virtual { v1, v0 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$TransientTextManager$Data;
  .line 139
    iget-object v1, v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$TransientTextManager$Data;->text:Ljava/lang/CharSequence;
  .line 140
    iget v0, v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$TransientTextManager$Data;->icon:I
  :L0
  .line 146
    iget-object v2, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$TransientTextManager$1;->this$1:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$TransientTextManager;
    invoke-static { v2 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$TransientTextManager;->access$200(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$TransientTextManager;)Landroid/widget/TextView;
    move-result-object v2
    invoke-virtual { v2, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 147
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$TransientTextManager$1;->this$1:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$TransientTextManager;
    invoke-static { v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$TransientTextManager;->access$200(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$TransientTextManager;)Landroid/widget/TextView;
    move-result-object v1
    invoke-virtual { v1, v0, v3, v3, v3 }, Landroid/widget/TextView;->setCompoundDrawablesWithIntrinsicBounds(IIII)V
  .line 148
    return-void
  :L1
  .line 142
    new-instance v0, Lcom/techno/technoui/themes/common/lockscreen/MutableInt;
    invoke-direct { v0, v3 }, Lcom/techno/technoui/themes/common/lockscreen/MutableInt;-><init>(I)V
  .line 143
    iget-object v1, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$TransientTextManager$1;->this$1:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$TransientTextManager;
    iget-object v1, v1, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$TransientTextManager;->this$0:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;
    invoke-static { v1, v0 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;->access$100(Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;Lcom/techno/technoui/themes/common/lockscreen/MutableInt;)Ljava/lang/CharSequence;
    move-result-object v1
  .line 144
    iget v0, v0, Lcom/techno/technoui/themes/common/lockscreen/MutableInt;->value:I
    goto :L0
.end method
