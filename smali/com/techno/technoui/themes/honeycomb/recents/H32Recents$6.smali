.class public Lcom/techno/technoui/themes/honeycomb/recents/H32Recents$6;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "H32Recents.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;->load()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;

.field final synthetic val$my:I

.method constructor <init>(Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 207
    iput-object p1, p0, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents$6;->this$0:Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;
    iput p2, p0, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents$6;->val$my:I
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .catch Ljava/lang/Throwable; { :L0 .. :L3 } :L12
  .catch Ljava/lang/Throwable; { :L6 .. :L7 } :L12
  .catch Ljava/lang/Throwable; { :L7 .. :L8 } :L13
  .catch Ljava/lang/Throwable; { :L10 .. :L11 } :L12
  .registers 14
  .prologue
    const/4 v1, 0
  .line 209
    new-instance v3, Ljava/util/ArrayList;
    invoke-direct { v3 }, Ljava/util/ArrayList;-><init>()V
  :L0
  .line 211
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents$6;->this$0:Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;
    iget-object v0, v0, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-virtual { v0 }, Landroid/accessibilityservice/AccessibilityService;->getPackageManager()Landroid/content/pm/PackageManager;
    move-result-object v4
  .line 212
    const-string v0, "com.techno.technoui.themes.common.recents.RcStore"
    invoke-static { v0 }, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;
    move-result-object v0
  .line 213
    const-string v2, "merged"
    const/4 v5, 1
    new-array v5, v5, [Ljava/lang/Class;
    const/4 v6, 0
    const-class v7, Landroid/content/Context;
    aput-object v7, v5, v6
    invoke-virtual { v0, v2, v5 }, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v0
  .line 214
    const/4 v2, 1
    invoke-virtual { v0, v2 }, Ljava/lang/reflect/Method;->setAccessible(Z)V
  .line 215
    const/4 v2, 0
    const/4 v5, 1
    new-array v5, v5, [Ljava/lang/Object;
    const/4 v6, 0
    iget-object v7, p0, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents$6;->this$0:Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;
    iget-object v7, v7, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;->svc:Landroid/accessibilityservice/AccessibilityService;
    aput-object v7, v5, v6
    invoke-virtual { v0, v2, v5 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/util/List;
  .line 216
    const-string v2, "com.techno.technoui.themes.common.recents.RcItem"
    invoke-static { v2 }, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;
    move-result-object v2
  .line 217
    const-string v5, "pkg"
    invoke-virtual { v2, v5 }, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;
    move-result-object v5
  .line 218
    const/4 v6, 1
    invoke-virtual { v5, v6 }, Ljava/lang/reflect/Field;->setAccessible(Z)V
  .line 219
    const-string v6, "thumb"
    invoke-virtual { v2, v6 }, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;
    move-result-object v6
  .line 220
    const/4 v2, 1
    invoke-virtual { v6, v2 }, Ljava/lang/reflect/Field;->setAccessible(Z)V
  .line 221
    new-instance v2, Landroid/content/Intent;
    const-string v7, "android.intent.action.MAIN"
    invoke-direct { v2, v7 }, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
    const-string v7, "android.intent.category.HOME"
    invoke-virtual { v2, v7 }, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;
    move-result-object v2
    const/4 v7, 0
    invoke-virtual { v4, v2, v7 }, Landroid/content/pm/PackageManager;->resolveActivity(Landroid/content/Intent;I)Landroid/content/pm/ResolveInfo;
    move-result-object v2
  .line 222
    if-eqz v2, :L5
    iget-object v2, v2, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;
    iget-object v2, v2, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;
  :L1
  .line 223
    invoke-interface { v0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v7
  :L2
    invoke-interface { v7 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L4
    invoke-interface { v7 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v8
  .line 224
    invoke-interface { v3 }, Ljava/util/List;->size()I
  :L3
    move-result v0
    const/16 v9, 10
    if-lt v0, v9, :L6
  :L4
  .line 251
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents$6;->this$0:Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;
    iget-object v0, v0, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;->h:Landroid/os/Handler;
    new-instance v1, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents$6$1;
    invoke-direct { v1, p0, v3 }, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents$6$1;-><init>(Lcom/techno/technoui/themes/honeycomb/recents/H32Recents$6;Ljava/util/List;)V
    invoke-virtual { v0, v1 }, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
  .line 258
    return-void
  :L5
    move-object v2, v1
  .line 222
    goto :L1
  :L6
  .line 227
    invoke-virtual { v5, v8 }, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/String;
  .line 228
    if-eqz v0, :L2
    invoke-virtual { v0, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v9
    if-nez v9, :L2
    iget-object v9, p0, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents$6;->this$0:Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;
    iget-object v9, v9, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-virtual { v9 }, Landroid/accessibilityservice/AccessibilityService;->getPackageName()Ljava/lang/String;
    move-result-object v9
    invoke-virtual { v0, v9 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v9
    if-nez v9, :L2
  .line 231
    invoke-virtual { v4, v0 }, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;
    move-result-object v9
  .line 232
    if-eqz v9, :L2
  .line 235
    const/4 v0, 0
    invoke-virtual { v4, v9, v0 }, Landroid/content/pm/PackageManager;->resolveActivity(Landroid/content/Intent;I)Landroid/content/pm/ResolveInfo;
    move-result-object v10
  .line 236
    if-eqz v10, :L2
  .line 239
    const/high16 v0, 0x18100000
    invoke-virtual { v9, v0 }, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;
  :L7
  .line 242
    invoke-virtual { v6, v8 }, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;
  :L8
    move-result-object v0
  :L9
  .line 246
    const/4 v8, 4
  :L10
    new-array v8, v8, [Ljava/lang/Object;
    const/4 v11, 0
    iget-object v12, v10, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;
    invoke-virtual { v12, v4 }, Landroid/content/pm/ActivityInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;
    move-result-object v12
    aput-object v12, v8, v11
    const/4 v11, 1
    iget-object v10, v10, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;
    invoke-virtual { v10, v4 }, Landroid/content/pm/ActivityInfo;->loadIcon(Landroid/content/pm/PackageManager;)Landroid/graphics/drawable/Drawable;
    move-result-object v10
    aput-object v10, v8, v11
    const/4 v10, 2
    aput-object v9, v8, v10
    const/4 v9, 3
    aput-object v0, v8, v9
    invoke-interface { v3, v8 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  :L11
    goto :L2
  :L12
  .line 248
    move-exception v0
    goto :L4
  :L13
  .line 243
    move-exception v0
    move-object v0, v1
    goto :L9
.end method
