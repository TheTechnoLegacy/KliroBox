.class public Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41$TransientTextManager$Data;
.super Ljava/lang/Object;
.source "KeyguardStatusViewManager41.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41$TransientTextManager;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 2
  name = "Data"
.end annotation

.field final icon:I

.field final text:Ljava/lang/CharSequence;

.field final synthetic this$1:Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41$TransientTextManager;

.method constructor <init>(Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41$TransientTextManager;Ljava/lang/CharSequence;I)V
  .registers 4
  .prologue
  .line 110
    iput-object p1, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41$TransientTextManager$Data;->this$1:Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41$TransientTextManager;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 111
    iput-object p2, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41$TransientTextManager$Data;->text:Ljava/lang/CharSequence;
  .line 112
    iput p3, p0, Lcom/techno/technoui/themes/icsmr/lockscreen/KeyguardStatusViewManager41$TransientTextManager$Data;->icon:I
  .line 113
    return-void
.end method
