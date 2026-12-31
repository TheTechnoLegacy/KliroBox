.class public final Lcom/techno/technoui/themes/keylimepie/recents/RecentTasksLoader44;
.super Ljava/lang/Object;
.source "RecentTasksLoader44.java"

.field private static sInstance:Lcom/techno/technoui/themes/keylimepie/recents/RecentTasksLoader44;

.field private final mDefaultIcon:Landroid/graphics/drawable/Drawable;

.field private final mDefaultThumbnail:Landroid/graphics/drawable/Drawable;

.method private constructor <init>(Landroid/content/Context;)V
  .registers 6
  .prologue
  .line 24
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 26
    invoke-virtual { p1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    const-string v1, "dimen"
    const-string v2, "rk44_status_bar_recents_thumbnail_width"
    invoke-static { p1, v1, v2 }, Lcom/techno/technoui/themes/keylimepie/recents/Rk;->r(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v0
  .line 27
    invoke-virtual { p1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    const-string v2, "dimen"
    const-string v3, "rk44_status_bar_recents_thumbnail_height"
    invoke-static { p1, v2, v3 }, Lcom/techno/technoui/themes/keylimepie/recents/Rk;->r(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    move-result v2
    invoke-virtual { v1, v2 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v1
  .line 28
    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;
    invoke-static { v0, v1, v2 }, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;
    move-result-object v0
  .line 29
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/graphics/Bitmap;->eraseColor(I)V
  .line 30
    new-instance v1, Landroid/graphics/drawable/BitmapDrawable;
    invoke-virtual { p1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v2
    invoke-direct { v1, v2, v0 }, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V
    iput-object v1, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentTasksLoader44;->mDefaultThumbnail:Landroid/graphics/drawable/Drawable;
  .line 31
    invoke-virtual { p1 }, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/pm/PackageManager;->getDefaultActivityIcon()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentTasksLoader44;->mDefaultIcon:Landroid/graphics/drawable/Drawable;
  .line 32
    return-void
.end method

.method static declared-synchronized getInstance(Landroid/content/Context;)Lcom/techno/technoui/themes/keylimepie/recents/RecentTasksLoader44;
  .catchall { :L0 .. :L3 } :L4
  .registers 4
  .prologue
  .line 18
    const-class v1, Lcom/techno/technoui/themes/keylimepie/recents/RecentTasksLoader44;
    monitor-enter v1
  :L0
    sget-object v0, Lcom/techno/technoui/themes/keylimepie/recents/RecentTasksLoader44;->sInstance:Lcom/techno/technoui/themes/keylimepie/recents/RecentTasksLoader44;
    if-nez v0, :L2
  .line 19
    new-instance v0, Lcom/techno/technoui/themes/keylimepie/recents/RecentTasksLoader44;
    invoke-virtual { p0 }, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;
    move-result-object v2
    if-eqz v2, :L1
    invoke-virtual { p0 }, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;
    move-result-object p0
  :L1
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentTasksLoader44;-><init>(Landroid/content/Context;)V
    sput-object v0, Lcom/techno/technoui/themes/keylimepie/recents/RecentTasksLoader44;->sInstance:Lcom/techno/technoui/themes/keylimepie/recents/RecentTasksLoader44;
  :L2
  .line 21
    sget-object v0, Lcom/techno/technoui/themes/keylimepie/recents/RecentTasksLoader44;->sInstance:Lcom/techno/technoui/themes/keylimepie/recents/RecentTasksLoader44;
  :L3
    monitor-exit v1
    return-object v0
  :L4
  .line 18
    move-exception v0
    monitor-exit v1
    throw v0
.end method

.method cancelLoadingThumbnailsAndIcons(Lcom/techno/technoui/themes/keylimepie/recents/RecentsPanelView44;)V
  .registers 2
  .prologue
  .line 50
    return-void
.end method

.method getDefaultIcon()Landroid/graphics/drawable/Drawable;
  .registers 2
  .prologue
  .line 39
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentTasksLoader44;->mDefaultIcon:Landroid/graphics/drawable/Drawable;
    return-object v0
.end method

.method getDefaultThumbnail()Landroid/graphics/drawable/Drawable;
  .registers 2
  .prologue
  .line 35
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentTasksLoader44;->mDefaultThumbnail:Landroid/graphics/drawable/Drawable;
    return-object v0
.end method

.method isFirstScreenful()Z
  .registers 2
  .prologue
  .line 43
    const/4 v0, 0
    return v0
.end method

.method loadTasksInBackground()V
  .registers 1
  .prologue
  .line 47
    return-void
.end method

.method remove(Lcom/techno/technoui/themes/keylimepie/recents/TaskDescription44;)V
  .registers 2
  .prologue
  .line 53
    return-void
.end method
