.class public final Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/UserInfoController;
.super Ljava/lang/Object;
.source "UserInfoController.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/UserInfoController$OnUserInfoChangedListener;
  }
.end annotation

.field private final l:Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/ArrayList",
      "<",
      "Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/UserInfoController$OnUserInfoChangedListener;",
      ">;"
    }
  .end annotation
.end field

.field private name:Ljava/lang/String;

.field private picture:Landroid/graphics/drawable/Drawable;

.method public constructor <init>(Landroid/content/Context;)V
  .registers 3
  .prologue
  .line 14
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 12
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/UserInfoController;->l:Ljava/util/ArrayList;
  .line 14
    return-void
.end method

.method public addListener(Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/UserInfoController$OnUserInfoChangedListener;)V
  .registers 4
  .prologue
  .line 15
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/UserInfoController;->l:Ljava/util/ArrayList;
    invoke-virtual { v0, p1 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/UserInfoController;->name:Ljava/lang/String;
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/UserInfoController;->picture:Landroid/graphics/drawable/Drawable;
    invoke-interface { p1, v0, v1 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/UserInfoController$OnUserInfoChangedListener;->onUserInfoChanged(Ljava/lang/String;Landroid/graphics/drawable/Drawable;)V
    return-void
.end method

.method public reloadUserInfo()V
  .registers 1
  .prologue
  .line 17
    return-void
.end method

.method public set(Ljava/lang/String;Landroid/graphics/drawable/Drawable;)V
  .registers 5
  .prologue
  .line 16
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/UserInfoController;->name:Ljava/lang/String;
    iput-object p2, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/UserInfoController;->picture:Landroid/graphics/drawable/Drawable;
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/UserInfoController;->l:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L0
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L1
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/UserInfoController$OnUserInfoChangedListener;
    invoke-interface { v0, p1, p2 }, Lcom/techno/technoui/themes/lollipop/panel/statusbar/policy/UserInfoController$OnUserInfoChangedListener;->onUserInfoChanged(Ljava/lang/String;Landroid/graphics/drawable/Drawable;)V
    goto :L0
  :L1
    return-void
.end method
