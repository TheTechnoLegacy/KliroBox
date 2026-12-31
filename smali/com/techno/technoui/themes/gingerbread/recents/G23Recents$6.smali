.class public Lcom/techno/technoui/themes/gingerbread/recents/G23Recents$6;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "G23Recents.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->loadAsync(Landroid/accessibilityservice/AccessibilityService;Landroid/view/View;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic val$my:I

.field final synthetic val$s:Landroid/accessibilityservice/AccessibilityService;

.method constructor <init>(Landroid/accessibilityservice/AccessibilityService;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 402
    iput-object p1, p0, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents$6;->val$s:Landroid/accessibilityservice/AccessibilityService;
    iput p2, p0, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents$6;->val$my:I
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .catch Ljava/lang/Throwable; { :L0 .. :L3 } :L7
  .catch Ljava/lang/Throwable; { :L5 .. :L6 } :L7
  .registers 11
  .prologue
    const/4 v1, 0
  .line 404
    new-instance v2, Ljava/util/ArrayList;
    invoke-direct { v2 }, Ljava/util/ArrayList;-><init>()V
  :L0
  .line 406
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents$6;->val$s:Landroid/accessibilityservice/AccessibilityService;
    invoke-virtual { v0 }, Landroid/accessibilityservice/AccessibilityService;->getPackageManager()Landroid/content/pm/PackageManager;
    move-result-object v3
  .line 407
    const-string v0, "com.techno.technoui.themes.common.recents.RcStore"
    invoke-static { v0 }, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;
    move-result-object v0
  .line 408
    const-string v4, "merged"
    const/4 v5, 1
    new-array v5, v5, [Ljava/lang/Class;
    const/4 v6, 0
    const-class v7, Landroid/content/Context;
    aput-object v7, v5, v6
    invoke-virtual { v0, v4, v5 }, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v0
  .line 409
    const/4 v4, 1
    invoke-virtual { v0, v4 }, Ljava/lang/reflect/Method;->setAccessible(Z)V
  .line 410
    const/4 v4, 0
    const/4 v5, 1
    new-array v5, v5, [Ljava/lang/Object;
    const/4 v6, 0
    iget-object v7, p0, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents$6;->val$s:Landroid/accessibilityservice/AccessibilityService;
    aput-object v7, v5, v6
    invoke-virtual { v0, v4, v5 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/util/List;
  .line 411
    const-string v4, "com.techno.technoui.themes.common.recents.RcItem"
    invoke-static { v4 }, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;
    move-result-object v4
  .line 412
    const-string v5, "pkg"
    invoke-virtual { v4, v5 }, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;
    move-result-object v4
  .line 413
    const/4 v5, 1
    invoke-virtual { v4, v5 }, Ljava/lang/reflect/Field;->setAccessible(Z)V
  .line 414
    new-instance v5, Landroid/content/Intent;
    const-string v6, "android.intent.action.MAIN"
    invoke-direct { v5, v6 }, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
    const-string v6, "android.intent.category.HOME"
    invoke-virtual { v5, v6 }, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;
    move-result-object v5
    const/4 v6, 0
    invoke-virtual { v3, v5, v6 }, Landroid/content/pm/PackageManager;->resolveActivity(Landroid/content/Intent;I)Landroid/content/pm/ResolveInfo;
    move-result-object v5
  .line 415
    if-eqz v5, :L1
    iget-object v1, v5, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;
    iget-object v1, v1, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;
  :L1
  .line 416
    invoke-interface { v0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v5
  :L2
    invoke-interface { v5 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L4
    invoke-interface { v5 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
  .line 417
    invoke-interface { v2 }, Ljava/util/List;->size()I
    move-result v6
    sget v7, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->limit:I
  :L3
    if-lt v6, v7, :L5
  :L4
  .line 443
    sget-object v0, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents;->H:Landroid/os/Handler;
    new-instance v1, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents$6$1;
    invoke-direct { v1, p0, v2 }, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents$6$1;-><init>(Lcom/techno/technoui/themes/gingerbread/recents/G23Recents$6;Ljava/util/List;)V
    invoke-virtual { v0, v1 }, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
  .line 451
    return-void
  :L5
  .line 420
    invoke-virtual { v4, v0 }, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/String;
  .line 421
    if-eqz v0, :L2
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v6
    if-nez v6, :L2
    iget-object v6, p0, Lcom/techno/technoui/themes/gingerbread/recents/G23Recents$6;->val$s:Landroid/accessibilityservice/AccessibilityService;
    invoke-virtual { v6 }, Landroid/accessibilityservice/AccessibilityService;->getPackageName()Ljava/lang/String;
    move-result-object v6
    invoke-virtual { v0, v6 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v6
    if-nez v6, :L2
  .line 424
    invoke-virtual { v3, v0 }, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;
    move-result-object v0
  .line 425
    if-eqz v0, :L2
  .line 428
    const/4 v6, 0
    invoke-virtual { v3, v0, v6 }, Landroid/content/pm/PackageManager;->resolveActivity(Landroid/content/Intent;I)Landroid/content/pm/ResolveInfo;
    move-result-object v6
  .line 429
    if-eqz v6, :L2
  .line 432
    iget-object v7, v6, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;
    invoke-virtual { v7, v3 }, Landroid/content/pm/ActivityInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;
    move-result-object v7
  .line 433
    iget-object v6, v6, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;
    invoke-virtual { v6, v3 }, Landroid/content/pm/ActivityInfo;->loadIcon(Landroid/content/pm/PackageManager;)Landroid/graphics/drawable/Drawable;
    move-result-object v6
  .line 434
    if-eqz v7, :L2
    invoke-interface { v7 }, Ljava/lang/CharSequence;->length()I
    move-result v8
    if-eqz v8, :L2
    if-eqz v6, :L2
  .line 437
    const/high16 v8, 0x10100000
    invoke-virtual { v0, v8 }, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;
  .line 438
    const/4 v8, 3
    new-array v8, v8, [Ljava/lang/Object;
    const/4 v9, 0
    invoke-interface { v7 }, Ljava/lang/CharSequence;->toString()Ljava/lang/String;
    move-result-object v7
    aput-object v7, v8, v9
    const/4 v7, 1
    aput-object v6, v8, v7
    const/4 v6, 2
    aput-object v0, v8, v6
    invoke-interface { v2, v8 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  :L6
    goto :L2
  :L7
  .line 440
    move-exception v0
    goto :L4
.end method
