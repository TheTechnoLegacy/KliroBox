.class public Lcom/techno/technoui/themes/common/statusbar/BatStyle$2;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "BatStyle.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/common/statusbar/BatStyle;->install(Landroid/view/View;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic val$bar:Landroid/view/View;

.method constructor <init>(Landroid/view/View;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 2
  .prologue
  .line 40
    iput-object p1, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$2;->val$bar:Landroid/view/View;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .catch Ljava/lang/Throwable; { :L0 .. :L3 } :L6
  .catch Ljava/lang/Throwable; { :L3 .. :L4 } :L7
  .catch Ljava/lang/Throwable; { :L4 .. :L5 } :L6
  .registers 9
  .prologue
    const/4 v2, 1
  :L0
  .line 44
    iget-object v0, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$2;->val$bar:Landroid/view/View;
    invoke-virtual { v0 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v0
    const-string v1, "battery"
    invoke-virtual { v0, v1 }, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;
    move-result-object v0
  .line 45
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Ljava/lang/reflect/Field;->setAccessible(Z)V
  .line 46
    iget-object v1, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$2;->val$bar:Landroid/view/View;
    invoke-virtual { v0, v1 }, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/view/View;
  .line 47
    invoke-virtual { v0 }, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v1
    check-cast v1, Landroid/view/ViewGroup;
  .line 48
    instance-of v3, v1, Landroid/widget/LinearLayout;
    if-nez v3, :L2
  :L1
  .line 64
    return-void
  :L2
  .line 51
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v4, -2
    const/4 v5, -2
    invoke-direct { v3, v4, v5 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
  .line 52
    const/16 v4, 16
    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->gravity:I
  :L3
  .line 55
    iget-object v4, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$2;->val$bar:Landroid/view/View;
    invoke-virtual { v4 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v4
    const-string v5, "batTv"
    invoke-virtual { v4, v5 }, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;
  :L4
  .line 60
    new-instance v4, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;
    iget-object v5, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$2;->val$bar:Landroid/view/View;
    invoke-virtual { v5 }, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v5
    iget-object v6, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$2;->val$bar:Landroid/view/View;
    invoke-virtual { v6 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v6
    invoke-virtual { v6 }, Ljava/lang/Class;->getName()Ljava/lang/String;
    move-result-object v6
    const-string v7, ".keylimepie."
    invoke-virtual { v6, v7 }, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v6
    invoke-direct { v4, v5, v0, v2, v6 }, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;-><init>(Landroid/content/Context;Landroid/view/View;ZZ)V
    invoke-virtual { v1, v0 }, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I
    move-result v0
    add-int/lit8 v0, v0, 1
    invoke-virtual { v1, v4, v0, v3 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V
  :L5
    goto :L1
  :L6
  .line 61
    move-exception v0
    goto :L1
  :L7
  .line 57
    move-exception v2
  .line 58
    const/4 v2, 0
    goto :L4
.end method
