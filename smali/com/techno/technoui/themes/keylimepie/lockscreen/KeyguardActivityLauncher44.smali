.class public abstract Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardActivityLauncher44;
.super Ljava/lang/Object;
.source "KeyguardActivityLauncher44.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardActivityLauncher44$CameraWidgetInfo;
  }
.end annotation

.field private final static DEBUG:Z = false

.field private final static INSECURE_CAMERA_INTENT:Landroid/content/Intent;

.field private final static META_DATA_KEYGUARD_LAYOUT:Ljava/lang/String; = "com.android.keyguard.layout"

.field private final static SECURE_CAMERA_INTENT:Landroid/content/Intent;

.field private final static TAG:Ljava/lang/String;

.method static constructor <clinit>()V
  .registers 2
  .prologue
  .line 41
    const-class v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardActivityLauncher44;
    invoke-virtual { v0 }, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;
    move-result-object v0
    sput-object v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardActivityLauncher44;->TAG:Ljava/lang/String;
  .line 42
    sget-boolean v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardHostView44;->DEBUG:Z
    sput-boolean v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardActivityLauncher44;->DEBUG:Z
  .line 44
    new-instance v0, Landroid/content/Intent;
    const-string v1, "android.media.action.STILL_IMAGE_CAMERA_SECURE"
    invoke-direct { v0, v1 }, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
    const/high16 v1, 0x800000
  .line 46
    invoke-virtual { v0, v1 }, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;
    move-result-object v0
    sput-object v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardActivityLauncher44;->SECURE_CAMERA_INTENT:Landroid/content/Intent;
  .line 47
    new-instance v0, Landroid/content/Intent;
    const-string v1, "android.media.action.STILL_IMAGE_CAMERA"
    invoke-direct { v0, v1 }, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
    sput-object v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardActivityLauncher44;->INSECURE_CAMERA_INTENT:Landroid/content/Intent;
    return-void
.end method

.method public constructor <init>()V
  .registers 1
  .prologue
  .line 40
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method private dismissKeyguardOnNextActivity()V
  .registers 1
  .prologue
  .line 173
    return-void
.end method

.method private getCameraIntent()Landroid/content/Intent;
  .registers 2
  .prologue
  .line 194
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardActivityLauncher44;->getLockPatternUtils()Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;->isSecure()Z
    move-result v0
    if-eqz v0, :L1
    sget-object v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardActivityLauncher44;->SECURE_CAMERA_INTENT:Landroid/content/Intent;
  :L0
    return-object v0
  :L1
    sget-object v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardActivityLauncher44;->INSECURE_CAMERA_INTENT:Landroid/content/Intent;
    goto :L0
.end method

.method private startActivityForCurrentUser(Landroid/content/Intent;Landroid/os/Bundle;Landroid/os/Handler;Ljava/lang/Runnable;)V
  .catch Ljava/lang/Throwable; { :L0 .. :L1 } :L4
  .catch Ljava/lang/Throwable; { :L2 .. :L3 } :L5
  .registers 8
  .prologue
  .line 177
    const/high16 v0, 0x10000000
    invoke-virtual { p1, v0 }, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;
  :L0
  .line 179
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardActivityLauncher44;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-virtual { v0, p1, p2 }, Landroid/content/Context;->startActivity(Landroid/content/Intent;Landroid/os/Bundle;)V
  :L1
  .line 184
    if-eqz p4, :L3
  :L2
  .line 186
    invoke-interface { p4 }, Ljava/lang/Runnable;->run()V
  :L3
  .line 191
    return-void
  :L4
  .line 180
    move-exception v0
  .line 181
    sget-object v1, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardActivityLauncher44;->TAG:Ljava/lang/String;
    const-string v2, "Error starting activity"
    invoke-static { v1, v2, v0 }, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    goto :L3
  :L5
  .line 187
    move-exception v0
  .line 188
    sget-object v1, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardActivityLauncher44;->TAG:Ljava/lang/String;
    const-string v2, "Error running onStarted callback"
    invoke-static { v1, v2, v0 }, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    goto :L3
.end method

.method private wouldLaunchResolverActivity(Landroid/content/Intent;)Z
  .registers 5
  .prologue
    const/high16 v2, 0x10000
  .line 198
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardActivityLauncher44;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;
    move-result-object v0
  .line 199
    invoke-virtual { v0, p1, v2 }, Landroid/content/pm/PackageManager;->resolveActivity(Landroid/content/Intent;I)Landroid/content/pm/ResolveInfo;
    move-result-object v1
  .line 201
    invoke-virtual { v0, p1, v2 }, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;
    move-result-object v0
  .line 203
    invoke-direct { p0, v1, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardActivityLauncher44;->wouldLaunchResolverActivity(Landroid/content/pm/ResolveInfo;Ljava/util/List;)Z
    move-result v0
    return v0
.end method

.method private wouldLaunchResolverActivity(Landroid/content/pm/ResolveInfo;Ljava/util/List;)Z
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/content/pm/ResolveInfo;",
      "Ljava/util/List",
      "<",
      "Landroid/content/pm/ResolveInfo;",
      ">;)Z"
    }
  .end annotation
  .registers 8
  .prologue
    const/4 v2, 0
  .line 209
    move v1, v2
  :L0
    invoke-interface { p2 }, Ljava/util/List;->size()I
    move-result v0
    if-ge v1, v0, :L3
  .line 210
    invoke-interface { p2, v1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/content/pm/ResolveInfo;
  .line 211
    iget-object v3, v0, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;
    iget-object v3, v3, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;
    iget-object v4, p1, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;
    iget-object v4, v4, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;
    invoke-virtual { v3, v4 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :L2
    iget-object v0, v0, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;
    iget-object v0, v0, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;
    iget-object v3, p1, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;
    iget-object v3, v3, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;
  .line 212
    invoke-virtual { v0, v3 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L2
  :L1
  .line 216
    return v2
  :L2
  .line 209
    add-int/lit8 v0, v1, 1
    move v1, v0
    goto :L0
  :L3
  .line 216
    const/4 v2, 1
    goto :L1
.end method

.method abstract getCallback()Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityCallback44;
.end method

.method public getCameraWidgetInfo()Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardActivityLauncher44$CameraWidgetInfo;
  .registers 8
  .prologue
    const/4 v0, 0
  .line 62
    new-instance v1, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardActivityLauncher44$CameraWidgetInfo;
    invoke-direct { v1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardActivityLauncher44$CameraWidgetInfo;-><init>()V
  .line 63
    invoke-direct { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardActivityLauncher44;->getCameraIntent()Landroid/content/Intent;
    move-result-object v2
  .line 64
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardActivityLauncher44;->getContext()Landroid/content/Context;
    move-result-object v3
    invoke-virtual { v3 }, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;
    move-result-object v3
  .line 65
    const/high16 v4, 0x10000
    invoke-virtual { v3, v2, v4 }, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;
    move-result-object v4
  .line 67
    invoke-interface { v4 }, Ljava/util/List;->size()I
    move-result v5
    if-nez v5, :L1
  .line 68
    sget-boolean v1, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardActivityLauncher44;->DEBUG:Z
    if-eqz v1, :L0
    sget-object v1, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardActivityLauncher44;->TAG:Ljava/lang/String;
    const-string v2, "getCameraWidgetInfo(): Nothing found"
    invoke-static { v1, v2 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  :L0
  .line 92
    return-object v0
  :L1
  .line 71
    const v5, 65664
    invoke-virtual { v3, v2, v5 }, Landroid/content/pm/PackageManager;->resolveActivity(Landroid/content/Intent;I)Landroid/content/pm/ResolveInfo;
    move-result-object v2
  .line 73
    sget-boolean v3, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardActivityLauncher44;->DEBUG:Z
    if-eqz v3, :L2
    sget-object v3, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardActivityLauncher44;->TAG:Ljava/lang/String;
    new-instance v5, Ljava/lang/StringBuilder;
    invoke-direct { v5 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v6, "getCameraWidgetInfo(): resolved: "
    invoke-virtual { v5, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    invoke-virtual { v5, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v5
    invoke-virtual { v5 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v5
    invoke-static { v3, v5 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  :L2
  .line 74
    invoke-direct { p0, v2, v4 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardActivityLauncher44;->wouldLaunchResolverActivity(Landroid/content/pm/ResolveInfo;Ljava/util/List;)Z
    move-result v3
    if-eqz v3, :L4
  .line 75
    sget-boolean v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardActivityLauncher44;->DEBUG:Z
    if-eqz v0, :L3
    sget-object v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardActivityLauncher44;->TAG:Ljava/lang/String;
    const-string v2, "getCameraWidgetInfo(): Would launch resolver"
    invoke-static { v0, v2 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  :L3
    move-object v0, v1
  .line 76
    goto :L0
  :L4
  .line 78
    if-eqz v2, :L0
    iget-object v3, v2, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;
    if-eqz v3, :L0
  .line 81
    iget-object v0, v2, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;
    iget-object v0, v0, Landroid/content/pm/ActivityInfo;->metaData:Landroid/os/Bundle;
    if-eqz v0, :L5
    iget-object v0, v2, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;
    iget-object v0, v0, Landroid/content/pm/ActivityInfo;->metaData:Landroid/os/Bundle;
    invoke-virtual { v0 }, Landroid/os/Bundle;->isEmpty()Z
    move-result v0
    if-eqz v0, :L7
  :L5
  .line 82
    sget-boolean v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardActivityLauncher44;->DEBUG:Z
    if-eqz v0, :L6
    sget-object v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardActivityLauncher44;->TAG:Ljava/lang/String;
    const-string v2, "getCameraWidgetInfo(): no metadata found"
    invoke-static { v0, v2 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  :L6
    move-object v0, v1
  .line 83
    goto :L0
  :L7
  .line 85
    iget-object v0, v2, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;
    iget-object v0, v0, Landroid/content/pm/ActivityInfo;->metaData:Landroid/os/Bundle;
    const-string v3, "com.android.keyguard.layout"
    invoke-virtual { v0, v3 }, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I
    move-result v0
  .line 86
    if-nez v0, :L9
  .line 87
    sget-boolean v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardActivityLauncher44;->DEBUG:Z
    if-eqz v0, :L8
    sget-object v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardActivityLauncher44;->TAG:Ljava/lang/String;
    const-string v2, "getCameraWidgetInfo(): no layout specified"
    invoke-static { v0, v2 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  :L8
    move-object v0, v1
  .line 88
    goto :L0
  :L9
  .line 90
    iget-object v2, v2, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;
    iget-object v2, v2, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;
    iput-object v2, v1, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardActivityLauncher44$CameraWidgetInfo;->contextPackage:Ljava/lang/String;
  .line 91
    iput v0, v1, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardActivityLauncher44$CameraWidgetInfo;->layoutId:I
    move-object v0, v1
  .line 92
    goto :L0
.end method

.method abstract getContext()Landroid/content/Context;
.end method

.method abstract getLockPatternUtils()Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;
.end method

.method public launchActivity(Landroid/content/Intent;ZZLandroid/os/Handler;Ljava/lang/Runnable;)V
  .registers 12
  .prologue
    const/4 v1, 0
  .line 137
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardActivityLauncher44;->getContext()Landroid/content/Context;
    move-result-object v0
  .line 138
    if-eqz p3, :L1
    const/4 v3, 0
  :L0
    move-object v0, p0
    move-object v1, p1
    move v2, p2
    move-object v4, p4
    move-object v5, p5
  .line 140
    invoke-virtual/range { v0 .. v5 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardActivityLauncher44;->launchActivityWithAnimation(Landroid/content/Intent;ZLandroid/os/Bundle;Landroid/os/Handler;Ljava/lang/Runnable;)V
  .line 141
    return-void
  :L1
  .line 139
    invoke-static { v0, v1, v1 }, Landroid/app/ActivityOptions;->makeCustomAnimation(Landroid/content/Context;II)Landroid/app/ActivityOptions;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/app/ActivityOptions;->toBundle()Landroid/os/Bundle;
    move-result-object v3
    goto :L0
.end method

.method public launchActivityWithAnimation(Landroid/content/Intent;ZLandroid/os/Bundle;Landroid/os/Handler;Ljava/lang/Runnable;)V
  .catch Landroid/content/ActivityNotFoundException; { :L0 .. :L2 } :L4
  .registers 13
  .prologue
    const/4 v6, 0
  .line 149
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardActivityLauncher44;->getLockPatternUtils()Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;
  .line 150
    const/high16 v0, 0x34000000
    invoke-virtual { p1, v0 }, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;
  :L0
  .line 157
    sget-boolean v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardActivityLauncher44;->DEBUG:Z
    if-eqz v0, :L1
    sget-object v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardActivityLauncher44;->TAG:Ljava/lang/String;
    const-string v1, "Starting activity for intent %s at %s"
    const/4 v2, 2
    new-array v2, v2, [Ljava/lang/Object;
    const/4 v3, 0
    aput-object p1, v2, v3
    const/4 v3, 1
  .line 158
    invoke-static { }, Landroid/os/SystemClock;->uptimeMillis()J
    move-result-wide v4
    invoke-static { v4, v5 }, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;
    move-result-object v4
    aput-object v4, v2, v3
  .line 157
    invoke-static { v1, v2 }, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v1
    invoke-static { v0, v1 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  :L1
  .line 159
    invoke-direct { p0, p1, p3, p4, p5 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardActivityLauncher44;->startActivityForCurrentUser(Landroid/content/Intent;Landroid/os/Bundle;Landroid/os/Handler;Ljava/lang/Runnable;)V
  :L2
  .line 165
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardActivityLauncher44;->getCallback()Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityCallback44;
    move-result-object v0
  .line 166
    if-eqz v0, :L3
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardActivityLauncher44;->getLockPatternUtils()Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;->isSecure()Z
    move-result v1
    if-nez v1, :L3
  .line 167
    invoke-interface { v0, v6 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardSecurityCallback44;->dismiss(Z)V
  :L3
  .line 169
    return-void
  :L4
  .line 160
    move-exception v0
  .line 161
    sget-object v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardActivityLauncher44;->TAG:Ljava/lang/String;
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "Activity not found for intent + "
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { p1 }, Landroid/content/Intent;->getAction()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-static { v0, v1 }, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    goto :L3
.end method

.method public launchCamera(Landroid/os/Handler;Ljava/lang/Runnable;)V
  .registers 12
  .prologue
    const/4 v4, 0
    const/4 v2, 0
  .line 96
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardActivityLauncher44;->getLockPatternUtils()Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;
    move-result-object v0
  .line 97
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;->isSecure()Z
    move-result v0
    if-eqz v0, :L2
  .line 99
    sget-object v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardActivityLauncher44;->SECURE_CAMERA_INTENT:Landroid/content/Intent;
    invoke-direct { p0, v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardActivityLauncher44;->wouldLaunchResolverActivity(Landroid/content/Intent;)Z
    move-result v0
    if-eqz v0, :L1
  .line 104
    sget-object v1, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardActivityLauncher44;->SECURE_CAMERA_INTENT:Landroid/content/Intent;
    move-object v0, p0
    move v3, v2
    move-object v5, v4
    invoke-virtual/range { v0 .. v5 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardActivityLauncher44;->launchActivity(Landroid/content/Intent;ZZLandroid/os/Handler;Ljava/lang/Runnable;)V
  :L0
  .line 112
    return-void
  :L1
  .line 106
    sget-object v4, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardActivityLauncher44;->SECURE_CAMERA_INTENT:Landroid/content/Intent;
    const/4 v5, 1
    move-object v3, p0
    move v6, v2
    move-object v7, p1
    move-object v8, p2
    invoke-virtual/range { v3 .. v8 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardActivityLauncher44;->launchActivity(Landroid/content/Intent;ZZLandroid/os/Handler;Ljava/lang/Runnable;)V
    goto :L0
  :L2
  .line 110
    sget-object v1, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardActivityLauncher44;->INSECURE_CAMERA_INTENT:Landroid/content/Intent;
    move-object v0, p0
    move v3, v2
    move-object v5, v4
    invoke-virtual/range { v0 .. v5 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardActivityLauncher44;->launchActivity(Landroid/content/Intent;ZZLandroid/os/Handler;Ljava/lang/Runnable;)V
    goto :L0
.end method

.method public launchWidgetPicker(I)V
  .registers 2
  .prologue
  .line 116
    invoke-virtual { p0, p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardActivityLauncher44;->showWidgetPicker(I)V
  .line 117
    return-void
.end method

.method abstract showWidgetPicker(I)V
.end method
