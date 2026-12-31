.class public final Lcom/techno/technoui/themes/keylimepie/recents/Recents44;
.super Landroid/widget/FrameLayout;
.implements Lcom/techno/technoui/themes/common/recents/RcStyle$Panel;
.implements Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$Host;
.source "Recents44.java"

.field private final panel:Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;

.field private final tasks:Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/ArrayList",
      "<",
      "Lcom/techno/technoui/themes/keylimepie/recents/TaskDescription44;",
      ">;"
    }
  .end annotation
.end field

.method public constructor <init>(Landroid/accessibilityservice/AccessibilityService;Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/accessibilityservice/AccessibilityService;",
      "Ljava/util/List",
      "<",
      "Lcom/techno/technoui/themes/common/recents/RcItem;",
      ">;)V"
    }
  .end annotation
  .registers 13
  .prologue
    const/4 v4, -1
    const/4 v3, 0
  .line 30
    invoke-direct { p0, p1 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
  .line 27
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/Recents44;->tasks:Ljava/util/ArrayList;
  .line 31
    new-instance v0, Landroid/view/ContextThemeWrapper;
    const v1, 16973931
    invoke-direct { v0, p1, v1 }, Landroid/view/ContextThemeWrapper;-><init>(Landroid/content/Context;I)V
  .line 32
    invoke-static { v0 }, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;
    move-result-object v0
    const-string v1, "layout"
    const-string v2, "rk44_status_bar_recent_panel"
    invoke-static { p1, v1, v2 }, Lcom/techno/technoui/themes/keylimepie/recents/Rk;->r(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    move-result v1
    const/4 v2, 0
    invoke-virtual { v0, v1, p0, v2 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object v0
  .line 33
    check-cast v0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/Recents44;->panel:Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;
  .line 34
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/Recents44;->panel:Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;
    invoke-virtual { v0, p0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->setHost(Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44$Host;)V
  .line 35
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/Recents44;->panel:Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;
    new-instance v1, Lcom/techno/technoui/themes/keylimepie/recents/Recents44$1;
    invoke-direct { v1, p0 }, Lcom/techno/technoui/themes/keylimepie/recents/Recents44$1;-><init>(Lcom/techno/technoui/themes/keylimepie/recents/Recents44;)V
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V
  .line 47
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/Recents44;->panel:Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;
    invoke-direct { v1, v4, v4 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-virtual { p0, v0, v1 }, Lcom/techno/technoui/themes/keylimepie/recents/Recents44;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 48
    invoke-static { p1 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentTasksLoader44;->getInstance(Landroid/content/Context;)Lcom/techno/technoui/themes/keylimepie/recents/RecentTasksLoader44;
    move-result-object v8
  .line 49
    invoke-interface { p2 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v9
  :L0
    invoke-interface { v9 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L3
    invoke-interface { v9 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    move-object v7, v0
    check-cast v7, Lcom/techno/technoui/themes/common/recents/RcItem;
  .line 50
    new-instance v0, Lcom/techno/technoui/themes/keylimepie/recents/TaskDescription44;
    iget v1, v7, Lcom/techno/technoui/themes/common/recents/RcItem;->taskId:I
    iget v2, v7, Lcom/techno/technoui/themes/common/recents/RcItem;->taskId:I
    iget-object v5, v7, Lcom/techno/technoui/themes/common/recents/RcItem;->pkg:Ljava/lang/String;
    move-object v4, v3
    move-object v6, v3
    invoke-direct/range { v0 .. v6 }, Lcom/techno/technoui/themes/keylimepie/recents/TaskDescription44;-><init>(IILandroid/content/pm/ResolveInfo;Landroid/content/Intent;Ljava/lang/String;Ljava/lang/CharSequence;)V
  .line 51
    iput-object v7, v0, Lcom/techno/technoui/themes/keylimepie/recents/TaskDescription44;->item:Lcom/techno/technoui/themes/common/recents/RcItem;
  .line 52
    iget-object v1, v7, Lcom/techno/technoui/themes/common/recents/RcItem;->label:Ljava/lang/CharSequence;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/recents/TaskDescription44;->setLabel(Ljava/lang/CharSequence;)V
  .line 53
    iget-object v1, v7, Lcom/techno/technoui/themes/common/recents/RcItem;->icon:Landroid/graphics/drawable/Drawable;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/recents/TaskDescription44;->setIcon(Landroid/graphics/drawable/Drawable;)V
  .line 54
    iget-object v1, v7, Lcom/techno/technoui/themes/common/recents/RcItem;->thumb:Landroid/graphics/Bitmap;
    if-eqz v1, :L2
    new-instance v1, Landroid/graphics/drawable/BitmapDrawable;
    invoke-virtual { p1 }, Landroid/accessibilityservice/AccessibilityService;->getResources()Landroid/content/res/Resources;
    move-result-object v2
    iget-object v4, v7, Lcom/techno/technoui/themes/common/recents/RcItem;->thumb:Landroid/graphics/Bitmap;
    invoke-direct { v1, v2, v4 }, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V
  :L1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/recents/TaskDescription44;->setThumbnail(Landroid/graphics/drawable/Drawable;)V
  .line 55
    iget-object v1, p0, Lcom/techno/technoui/themes/keylimepie/recents/Recents44;->tasks:Ljava/util/ArrayList;
    invoke-virtual { v1, v0 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    goto :L0
  :L2
  .line 54
    invoke-virtual { v8 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentTasksLoader44;->getDefaultThumbnail()Landroid/graphics/drawable/Drawable;
    move-result-object v1
    goto :L1
  :L3
  .line 57
    return-void
.end method

.method static synthetic access$000(Lcom/techno/technoui/themes/keylimepie/recents/Recents44;)Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;
  .registers 2
  .prologue
  .line 25
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/Recents44;->panel:Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;
    return-object v0
.end method

.method public appInfo(Ljava/lang/String;)V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L2
  .registers 6
  :L0
  .prologue
  .line 122
    new-instance v0, Landroid/content/Intent;
    const-string v1, "android.settings.APPLICATION_DETAILS_SETTINGS"
    const-string v2, "package"
    const/4 v3, 0
    invoke-static { v2, p1, v3 }, Landroid/net/Uri;->fromParts(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;
    move-result-object v2
    invoke-direct { v0, v1, v2 }, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V
  .line 123
    const/high16 v1, 0x10000000
    invoke-virtual { v0, v1 }, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;
  .line 124
    const/4 v1, 1
    invoke-static { v1 }, Lcom/techno/technoui/themes/common/recents/RcStyle;->hide(Z)V
  .line 125
    sget-object v1, Lcom/techno/technoui/themes/common/recents/RcStyle;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-virtual { v1, v0 }, Landroid/accessibilityservice/AccessibilityService;->startActivity(Landroid/content/Intent;)V
  :L1
  .line 129
    return-void
  :L2
  .line 126
    move-exception v0
    goto :L1
.end method

.method public dismissAndGoBack()V
  .registers 3
  .prologue
    const/4 v1, 0
  .line 92
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/Recents44;->panel:Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->show(Z)V
  .line 93
    invoke-static { v1 }, Lcom/techno/technoui/themes/common/recents/RcStyle;->hide(Z)V
  .line 94
    return-void
.end method

.method public dismissAndGoHome()V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L2
  .registers 3
  .prologue
    const/4 v1, 0
  .line 82
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/Recents44;->panel:Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->show(Z)V
  .line 83
    invoke-static { v1 }, Lcom/techno/technoui/themes/common/recents/RcStyle;->hide(Z)V
  :L0
  .line 85
    sget-object v0, Lcom/techno/technoui/themes/common/recents/RcStyle;->svc:Landroid/accessibilityservice/AccessibilityService;
    const/4 v1, 2
    invoke-virtual { v0, v1 }, Landroid/accessibilityservice/AccessibilityService;->performGlobalAction(I)Z
  :L1
  .line 89
    return-void
  :L2
  .line 86
    move-exception v0
    goto :L1
.end method

.method public enter()V
  .registers 5
  .prologue
    const/4 v3, 1
  .line 62
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/Recents44;->panel:Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;
    new-instance v1, Ljava/util/ArrayList;
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/recents/Recents44;->tasks:Ljava/util/ArrayList;
    invoke-direct { v1, v2 }, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V
    const/4 v2, 0
    invoke-virtual { v0, v3, v1, v2, v3 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->show(ZLjava/util/ArrayList;ZZ)V
  .line 63
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/Recents44;->tasks:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L0
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L1
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/keylimepie/recents/TaskDescription44;
  .line 64
    invoke-virtual { v0, v3 }, Lcom/techno/technoui/themes/keylimepie/recents/TaskDescription44;->setLoaded(Z)V
  .line 65
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/recents/Recents44;->panel:Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;
    invoke-virtual { v2, v0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->onTaskThumbnailLoaded(Lcom/techno/technoui/themes/keylimepie/recents/TaskDescription44;)V
    goto :L0
  :L1
  .line 68
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/Recents44;->panel:Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->onWindowAnimationStart()V
  .line 69
    return-void
.end method

.method public launch(Lcom/techno/technoui/themes/keylimepie/recents/TaskDescription44;Landroid/os/Bundle;)V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L4
  .catch Ljava/lang/Throwable; { :L2 .. :L3 } :L4
  .registers 5
  :L0
  .prologue
  .line 98
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/recents/Recents44;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;
    move-result-object v0
    iget-object v1, p1, Lcom/techno/technoui/themes/keylimepie/recents/TaskDescription44;->packageName:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;
    move-result-object v0
  .line 99
    if-eqz v0, :L1
  .line 100
    const/high16 v1, 0x10100000
    invoke-virtual { v0, v1 }, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;
  .line 101
    if-eqz p2, :L2
  .line 102
    sget-object v1, Lcom/techno/technoui/themes/common/recents/RcStyle;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-virtual { v1, v0, p2 }, Landroid/accessibilityservice/AccessibilityService;->startActivity(Landroid/content/Intent;Landroid/os/Bundle;)V
  :L1
  .line 110
    const/4 v0, 1
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/recents/RcStyle;->hide(Z)V
  .line 111
    return-void
  :L2
  .line 104
    sget-object v1, Lcom/techno/technoui/themes/common/recents/RcStyle;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-virtual { v1, v0 }, Landroid/accessibilityservice/AccessibilityService;->startActivity(Landroid/content/Intent;)V
  :L3
    goto :L1
  :L4
  .line 107
    move-exception v0
  .line 108
    iget-object v0, p1, Lcom/techno/technoui/themes/keylimepie/recents/TaskDescription44;->packageName:Ljava/lang/String;
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/recents/RcStyle;->startApp(Ljava/lang/String;)V
    goto :L1
.end method

.method public remove(Lcom/techno/technoui/themes/keylimepie/recents/TaskDescription44;)V
  .registers 3
  .prologue
  .line 114
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/Recents44;->tasks:Ljava/util/ArrayList;
    invoke-virtual { v0, p1 }, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z
  .line 115
    iget-object v0, p1, Lcom/techno/technoui/themes/keylimepie/recents/TaskDescription44;->item:Lcom/techno/technoui/themes/common/recents/RcItem;
    if-eqz v0, :L0
  .line 116
    iget-object v0, p1, Lcom/techno/technoui/themes/keylimepie/recents/TaskDescription44;->item:Lcom/techno/technoui/themes/common/recents/RcItem;
    invoke-static { v0 }, Lcom/techno/technoui/themes/common/recents/RcStyle;->remove(Lcom/techno/technoui/themes/common/recents/RcItem;)V
  :L0
  .line 118
    return-void
.end method

.method public thumb(Lcom/techno/technoui/themes/common/recents/RcItem;Landroid/graphics/Bitmap;)V
  .registers 7
  .prologue
  .line 72
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/Recents44;->tasks:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L0
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L1
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/keylimepie/recents/TaskDescription44;
  .line 73
    iget-object v2, v0, Lcom/techno/technoui/themes/keylimepie/recents/TaskDescription44;->item:Lcom/techno/technoui/themes/common/recents/RcItem;
    if-ne v2, p1, :L0
  .line 74
    new-instance v2, Landroid/graphics/drawable/BitmapDrawable;
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/recents/Recents44;->getResources()Landroid/content/res/Resources;
    move-result-object v3
    invoke-direct { v2, v3, p2 }, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V
    invoke-virtual { v0, v2 }, Lcom/techno/technoui/themes/keylimepie/recents/TaskDescription44;->setThumbnail(Landroid/graphics/drawable/Drawable;)V
  .line 75
    iget-object v2, p0, Lcom/techno/technoui/themes/keylimepie/recents/Recents44;->panel:Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;
    invoke-virtual { v2, v0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;->replaceThumbnail(Lcom/techno/technoui/themes/keylimepie/recents/TaskDescription44;)V
    goto :L0
  :L1
  .line 78
    return-void
.end method
