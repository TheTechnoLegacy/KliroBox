.class public Lcom/techno/technoui/themes/icsmr/notification/Jb41$1;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.source "Jb41.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/icsmr/notification/Jb41;->fix(Landroid/content/Context;Landroid/view/View;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/view/View;Landroid/widget/TextView;Landroid/widget/LinearLayout;Ljava/lang/Object;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic val$c:Landroid/content/Context;

.field final synthetic val$panel:Landroid/view/View;

.method constructor <init>(Landroid/content/Context;Landroid/view/View;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 46
    iput-object p1, p0, Lcom/techno/technoui/themes/icsmr/notification/Jb41$1;->val$c:Landroid/content/Context;
    iput-object p2, p0, Lcom/techno/technoui/themes/icsmr/notification/Jb41$1;->val$panel:Landroid/view/View;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/view/View;)V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L4
  .catch Ljava/lang/Throwable; { :L1 .. :L2 } :L3
  .registers 5
  :L0
  .prologue
  .line 49
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/notification/Jb41$1;->val$c:Landroid/content/Context;
    new-instance v1, Landroid/content/Intent;
    const-string v2, "android.settings.SETTINGS"
    invoke-direct { v1, v2 }, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
    const/high16 v2, 0x10000000
    invoke-virtual { v1, v2 }, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
  :L1
  .line 53
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/notification/Jb41$1;->val$panel:Landroid/view/View;
    invoke-virtual { v0 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v0
    const-string v1, "collapse"
    const/4 v2, 0
    new-array v2, v2, [Ljava/lang/Class;
    invoke-virtual { v0, v1, v2 }, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v0
  .line 54
    iget-object v1, p0, Lcom/techno/technoui/themes/icsmr/notification/Jb41$1;->val$panel:Landroid/view/View;
    const/4 v2, 0
    new-array v2, v2, [Ljava/lang/Object;
    invoke-virtual { v0, v1, v2 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
  :L2
  .line 57
    return-void
  :L3
  .line 55
    move-exception v0
    goto :L2
  :L4
  .line 50
    move-exception v0
    goto :L1
.end method
