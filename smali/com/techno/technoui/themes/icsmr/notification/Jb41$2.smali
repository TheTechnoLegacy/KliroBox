.class public Lcom/techno/technoui/themes/icsmr/notification/Jb41$2;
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

.field final synthetic val$qs:Ljava/lang/Object;

.field final synthetic val$rot:Landroid/widget/ImageView;

.method constructor <init>(Ljava/lang/Object;Landroid/widget/ImageView;Landroid/content/Context;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 4
  .prologue
  .line 84
    iput-object p1, p0, Lcom/techno/technoui/themes/icsmr/notification/Jb41$2;->val$qs:Ljava/lang/Object;
    iput-object p2, p0, Lcom/techno/technoui/themes/icsmr/notification/Jb41$2;->val$rot:Landroid/widget/ImageView;
    iput-object p3, p0, Lcom/techno/technoui/themes/icsmr/notification/Jb41$2;->val$c:Landroid/content/Context;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/view/View;)V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L2
  .registers 7
  :L0
  .prologue
  .line 87
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/notification/Jb41$2;->val$qs:Ljava/lang/Object;
    invoke-virtual { v0 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v0
    const-string v1, "onTile"
    const/4 v2, 1
    new-array v2, v2, [Ljava/lang/Class;
    const/4 v3, 0
    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;
    aput-object v4, v2, v3
    invoke-virtual { v0, v1, v2 }, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v0
  .line 88
    iget-object v1, p0, Lcom/techno/technoui/themes/icsmr/notification/Jb41$2;->val$qs:Ljava/lang/Object;
    const/4 v2, 1
    new-array v2, v2, [Ljava/lang/Object;
    const/4 v3, 0
    const/4 v4, 5
    invoke-static { v4 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v4
    aput-object v4, v2, v3
    invoke-virtual { v0, v1, v2 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
  :L1
  .line 91
    iget-object v0, p0, Lcom/techno/technoui/themes/icsmr/notification/Jb41$2;->val$rot:Landroid/widget/ImageView;
    new-instance v1, Lcom/techno/technoui/themes/icsmr/notification/Jb41$2$1;
    invoke-direct { v1, p0 }, Lcom/techno/technoui/themes/icsmr/notification/Jb41$2$1;-><init>(Lcom/techno/technoui/themes/icsmr/notification/Jb41$2;)V
    const-wide/16 v2, 400
    invoke-virtual { v0, v1, v2, v3 }, Landroid/widget/ImageView;->postDelayed(Ljava/lang/Runnable;J)Z
  .line 96
    return-void
  :L2
  .line 89
    move-exception v0
    goto :L1
.end method
