.class public Lcom/techno/technoui/themes/common/systembar/Hook;
.super Ljava/lang/Object;
.source "Hook.java"

# interfaces
.implements Lde/robv/android/xposed/IXposedHookLoadPackage;


# static fields
.field static final KEY:Ljava/lang/String; = "technoui_hide"

.field static final cache:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/Class",
            "<*>;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field static observing:Z

.field static volatile on:Z

.field static final views:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Ljava/lang/ref/WeakReference",
            "<",
            "Landroid/view/View;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 26
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/techno/technoui/themes/common/systembar/Hook;->cache:Ljava/util/HashMap;

    .line 27
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/techno/technoui/themes/common/systembar/Hook;->views:Ljava/util/ArrayList;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .prologue
    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static observe(Landroid/content/Context;)V
    .locals 7

    .prologue
    const/4 v6, 0x0

    .line 59
    sget-boolean v0, Lcom/techno/technoui/themes/common/systembar/Hook;->observing:Z

    if-eqz v0, :cond_0

    .line 85
    :goto_0
    return-void

    .line 62
    :cond_0
    const/4 v0, 0x1

    sput-boolean v0, Lcom/techno/technoui/themes/common/systembar/Hook;->observing:Z

    .line 63
    invoke-static {p0}, Lcom/techno/technoui/themes/common/systembar/Hook;->refresh(Landroid/content/Context;)V

    .line 65
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "technoui_hide"

    invoke-static {v1}, Landroid/provider/Settings$Global;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const/4 v2, 0x0

    new-instance v3, Lcom/techno/technoui/themes/common/systembar/Hook$1;

    new-instance v4, Landroid/os/Handler;

    .line 66
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v5

    invoke-direct {v4, v5}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    invoke-direct {v3, v4, p0}, Lcom/techno/technoui/themes/common/systembar/Hook$1;-><init>(Landroid/os/Handler;Landroid/content/Context;)V

    .line 65
    invoke-virtual {v0, v1, v2, v3}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 82
    :catch_0
    move-exception v0

    .line 83
    sput-boolean v6, Lcom/techno/technoui/themes/common/systembar/Hook;->observing:Z

    goto :goto_0
.end method

.method static refresh(Landroid/content/Context;)V
    .locals 5

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 52
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const-string v3, "technoui_hide"

    const/4 v4, 0x0

    invoke-static {v2, v3, v4}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v2

    if-ne v2, v0, :cond_0

    :goto_0
    sput-boolean v0, Lcom/techno/technoui/themes/common/systembar/Hook;->on:Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 56
    :goto_1
    return-void

    :cond_0
    move v0, v1

    .line 52
    goto :goto_0

    .line 53
    :catch_0
    move-exception v0

    goto :goto_1
.end method

.method static target(Ljava/lang/Object;)Z
    .locals 6

    .prologue
    .line 30
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    .line 31
    sget-object v3, Lcom/techno/technoui/themes/common/systembar/Hook;->cache:Ljava/util/HashMap;

    monitor-enter v3

    .line 32
    :try_start_0
    sget-object v0, Lcom/techno/technoui/themes/common/systembar/Hook;->cache:Ljava/util/HashMap;

    invoke-virtual {v0, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    .line 33
    if-eqz v0, :cond_0

    .line 34
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    monitor-exit v3

    .line 46
    :goto_0
    return v0

    .line 36
    :cond_0
    const/4 v0, 0x0

    move-object v1, v2

    .line 37
    :goto_1
    if-eqz v1, :cond_2

    const-class v4, Landroid/view/View;

    if-eq v1, v4, :cond_2

    .line 38
    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v4

    .line 39
    const-string v5, "PhoneStatusBarView"

    invoke-virtual {v4, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_1

    const-string v5, "NavigationBarView"

    invoke-virtual {v4, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_1

    const-string v5, "NavigationBarFrame"

    .line 40
    invoke-virtual {v4, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_1

    const-string v5, "KeyguardStatusBarView"

    invoke-virtual {v4, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 41
    :cond_1
    const/4 v0, 0x1

    .line 45
    :cond_2
    sget-object v1, Lcom/techno/technoui/themes/common/systembar/Hook;->cache:Ljava/util/HashMap;

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-virtual {v1, v2, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 46
    monitor-exit v3

    goto :goto_0

    .line 47
    :catchall_0
    move-exception v0

    monitor-exit v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0

    .line 37
    :cond_3
    :try_start_1
    invoke-virtual {v1}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-result-object v1

    goto :goto_1
.end method


# virtual methods
.method public handleLoadPackage(Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .prologue
    const/4 v6, 0x2

    const/4 v5, 0x1

    const/4 v4, 0x0

    .line 89
    const-string v0, "com.android.systemui"

    iget-object v1, p1, Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;->packageName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 127
    :goto_0
    return-void

    .line 92
    :cond_0
    const-class v0, Landroid/view/View;

    const-string v1, "setAlpha"

    new-array v2, v6, [Ljava/lang/Object;

    sget-object v3, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    aput-object v3, v2, v4

    new-instance v3, Lcom/techno/technoui/themes/common/systembar/Hook$2;

    invoke-direct {v3, p0}, Lcom/techno/technoui/themes/common/systembar/Hook$2;-><init>(Lcom/techno/technoui/themes/common/systembar/Hook;)V

    aput-object v3, v2, v5

    invoke-static {v0, v1, v2}, Lde/robv/android/xposed/XposedHelpers;->findAndHookMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 100
    const-class v0, Landroid/view/View;

    const-string v1, "setVisibility"

    new-array v2, v6, [Ljava/lang/Object;

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v3, v2, v4

    new-instance v3, Lcom/techno/technoui/themes/common/systembar/Hook$3;

    invoke-direct {v3, p0}, Lcom/techno/technoui/themes/common/systembar/Hook$3;-><init>(Lcom/techno/technoui/themes/common/systembar/Hook;)V

    aput-object v3, v2, v5

    invoke-static {v0, v1, v2}, Lde/robv/android/xposed/XposedHelpers;->findAndHookMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 108
    const-class v0, Landroid/view/View;

    const-string v1, "onAttachedToWindow"

    new-array v2, v5, [Ljava/lang/Object;

    new-instance v3, Lcom/techno/technoui/themes/common/systembar/Hook$4;

    invoke-direct {v3, p0}, Lcom/techno/technoui/themes/common/systembar/Hook$4;-><init>(Lcom/techno/technoui/themes/common/systembar/Hook;)V

    aput-object v3, v2, v4

    invoke-static {v0, v1, v2}, Lde/robv/android/xposed/XposedHelpers;->findAndHookMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 126
    const-string v0, "TechnoUI: System UI hook installed"

    invoke-static {v0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    goto :goto_0
.end method
