.class public Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41$TransientTextManager;
.super Ljava/lang/Object;
.source "KeyguardStatusViewManager41.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 2
  name = "TransientTextManager"
.end annotation
.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41$TransientTextManager$Data;
  }
.end annotation

.field private mMessages:Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/ArrayList",
      "<",
      "Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41$TransientTextManager$Data;",
      ">;"
    }
  .end annotation
.end field

.field private mTextView:Landroid/widget/TextView;

.field final synthetic this$0:Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;

.method constructor <init>(Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;Landroid/widget/TextView;)V
  .registers 5
  .prologue
  .line 117
    iput-object p1, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41$TransientTextManager;->this$0:Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 115
    new-instance v0, Ljava/util/ArrayList;
    const/4 v1, 5
    invoke-direct { v0, v1 }, Ljava/util/ArrayList;-><init>(I)V
    iput-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41$TransientTextManager;->mMessages:Ljava/util/ArrayList;
  .line 118
    iput-object p2, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41$TransientTextManager;->mTextView:Landroid/widget/TextView;
  .line 119
    return-void
.end method

.method static synthetic access$000(Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41$TransientTextManager;)Ljava/util/ArrayList;
  .registers 2
  .prologue
  .line 105
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41$TransientTextManager;->mMessages:Ljava/util/ArrayList;
    return-object v0
.end method

.method static synthetic access$200(Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41$TransientTextManager;)Landroid/widget/TextView;
  .registers 2
  .prologue
  .line 105
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41$TransientTextManager;->mTextView:Landroid/widget/TextView;
    return-object v0
.end method

.method post(Ljava/lang/CharSequence;IJ)V
  .registers 8
  .prologue
    const/4 v1, 0
  .line 126
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41$TransientTextManager;->mTextView:Landroid/widget/TextView;
    if-nez v0, :L1
  :L0
  .line 151
    return-void
  :L1
  .line 129
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41$TransientTextManager;->mTextView:Landroid/widget/TextView;
    invoke-virtual { v0, p1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 130
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41$TransientTextManager;->mTextView:Landroid/widget/TextView;
    invoke-virtual { v0, p2, v1, v1, v1 }, Landroid/widget/TextView;->setCompoundDrawablesWithIntrinsicBounds(IIII)V
  .line 131
    new-instance v0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41$TransientTextManager$Data;
    invoke-direct { v0, p0, p1, p2 }, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41$TransientTextManager$Data;-><init>(Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41$TransientTextManager;Ljava/lang/CharSequence;I)V
  .line 132
    iget-object v1, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41$TransientTextManager;->this$0:Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;
    invoke-static { v1 }, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;->access$300(Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41;)Landroid/view/View;
    move-result-object v1
    new-instance v2, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41$TransientTextManager$1;
    invoke-direct { v2, p0, v0 }, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41$TransientTextManager$1;-><init>(Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41$TransientTextManager;Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41$TransientTextManager$Data;)V
    invoke-virtual { v1, v2, p3, p4 }, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z
    goto :L0
.end method
