.class public Lcom/techno/technoui/themes/common/recents/RcPanel$7;
.super Ljava/lang/Object;
.source "RcPanel.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/techno/technoui/themes/common/recents/RcPanel;->loadAsync(Ljava/util/List;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$g:I

.field final synthetic val$initial:Ljava/util/List;


# direct methods
.method constructor <init>(Ljava/util/List;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 334
    iput-object p1, p0, Lcom/techno/technoui/themes/common/recents/RcPanel$7;->val$initial:Ljava/util/List;

    iput p2, p0, Lcom/techno/technoui/themes/common/recents/RcPanel$7;->val$g:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 9

    .prologue
    const/4 v1, 0x0

    .line 338
    :try_start_0
    sget-object v0, Lcom/techno/technoui/themes/common/recents/RcPanel;->svc:Landroid/accessibilityservice/AccessibilityService;

    invoke-static {v0}, Lcom/techno/technoui/themes/common/recents/Rc;->root(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 413
    :cond_0
    :goto_0
    return-void

    .line 341
    :cond_1
    iget-object v4, p0, Lcom/techno/technoui/themes/common/recents/RcPanel$7;->val$initial:Ljava/util/List;

    .line 342
    sget-boolean v0, Lcom/techno/technoui/themes/common/recents/RcPanel;->wallOk:Z

    if-nez v0, :cond_2

    .line 343
    const-string v0, "ls /data/system/users/0/ 2>&1"

    invoke-static {v0}, Lcom/techno/technoui/themes/common/recents/RcStore;->su(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 344
    const-string v0, "cat /data/system/users/0/wallpaper_orig 2>/dev/null || cat /data/system/users/0/wallpaper 2>/dev/null"

    invoke-static {v0}, Lcom/techno/technoui/themes/common/recents/RcStore;->suBytes(Ljava/lang/String;)[B

    move-result-object v6

    .line 345
    const/4 v3, 0x0

    .line 346
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "bytes="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    if-nez v6, :cond_4

    const/4 v0, -0x1

    :goto_1
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 347
    if-eqz v6, :cond_8

    array-length v0, v6
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_1

    const/16 v7, 0x64

    if-le v0, v7, :cond_8

    .line 349
    :try_start_1
    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 350
    const/4 v7, 0x2

    iput v7, v0, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 351
    const/4 v7, 0x0

    array-length v8, v6

    invoke-static {v6, v7, v8, v0}, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0

    move-result-object v3

    move-object v0, v2

    .line 357
    :goto_2
    if-eqz v3, :cond_5

    .line 358
    :try_start_2
    sget-object v0, Lcom/techno/technoui/themes/common/recents/RcPanel;->H:Landroid/os/Handler;

    new-instance v2, Lcom/techno/technoui/themes/common/recents/RcPanel$7$1;

    invoke-direct {v2, p0, v3}, Lcom/techno/technoui/themes/common/recents/RcPanel$7$1;-><init>(Lcom/techno/technoui/themes/common/recents/RcPanel$7;Landroid/graphics/Bitmap;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 377
    :cond_2
    :goto_3
    invoke-static {v4}, Lcom/techno/technoui/themes/common/recents/RcIds;->assign(Ljava/util/List;)V

    invoke-static {}, Lcom/techno/technoui/themes/common/recents/RcStore;->scanSnaps()V

    .line 379
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 380
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_4
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/techno/technoui/themes/common/recents/RcItem;

    .line 381
    iget v4, v0, Lcom/techno/technoui/themes/common/recents/RcItem;->taskId:I

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const/16 v5, 0x20

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 382
    iget v4, p0, Lcom/techno/technoui/themes/common/recents/RcPanel$7;->val$g:I

    sget v5, Lcom/techno/technoui/themes/common/recents/RcPanel;->gen:I

    if-ne v4, v5, :cond_0

    .line 385
    invoke-static {v0}, Lcom/techno/technoui/themes/common/recents/RcStore;->loadThumb(Lcom/techno/technoui/themes/common/recents/RcItem;)Landroid/graphics/Bitmap;

    move-result-object v4

    .line 386
    if-eqz v4, :cond_3

    .line 387
    add-int/lit8 v1, v1, 0x1

    .line 388
    sget-object v5, Lcom/techno/technoui/themes/common/recents/RcStore;->thumbs:Ljava/util/HashMap;

    iget-object v6, v0, Lcom/techno/technoui/themes/common/recents/RcItem;->pkg:Ljava/lang/String;

    invoke-virtual {v5, v6, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 389
    sget-object v5, Lcom/techno/technoui/themes/common/recents/RcPanel;->H:Landroid/os/Handler;

    new-instance v6, Lcom/techno/technoui/themes/common/recents/RcPanel$7$3;

    invoke-direct {v6, p0, v0, v4}, Lcom/techno/technoui/themes/common/recents/RcPanel$7$3;-><init>(Lcom/techno/technoui/themes/common/recents/RcPanel$7;Lcom/techno/technoui/themes/common/recents/RcItem;Landroid/graphics/Bitmap;)V

    invoke-virtual {v5, v6}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_3
    move v0, v1

    move v1, v0

    .line 398
    goto :goto_4

    .line 346
    :cond_4
    array-length v0, v6

    goto :goto_1

    .line 352
    :catch_0
    move-exception v0

    .line 353
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v6, " "

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_2

    .line 367
    :cond_5
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "No wallpaper image ("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ") users/0: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    if-nez v5, :cond_6

    const-string v0, ""

    :goto_5
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 368
    sget-object v2, Lcom/techno/technoui/themes/common/recents/RcPanel;->H:Landroid/os/Handler;

    new-instance v3, Lcom/techno/technoui/themes/common/recents/RcPanel$7$2;

    invoke-direct {v3, p0, v0}, Lcom/techno/technoui/themes/common/recents/RcPanel$7$2;-><init>(Lcom/techno/technoui/themes/common/recents/RcPanel$7;Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto/16 :goto_3

    .line 410
    :catch_1
    move-exception v0

    goto/16 :goto_0

    .line 367
    :cond_6
    const/16 v0, 0xa

    const/16 v3, 0x2c

    invoke-virtual {v5, v0, v3}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    goto :goto_5

    .line 399
    :cond_7
    if-nez v1, :cond_0

    .line 400
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "No thumbnails. dir="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lcom/techno/technoui/themes/common/recents/RcStore;->snapDir:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " ids="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " files="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lcom/techno/technoui/themes/common/recents/RcStore;->snapNames:Ljava/lang/String;

    const/16 v2, 0xa

    const/16 v3, 0x2c

    .line 401
    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " dump="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lcom/techno/technoui/themes/common/recents/RcStore;->lastDump:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 402
    sget-object v1, Lcom/techno/technoui/themes/common/recents/RcPanel;->H:Landroid/os/Handler;

    new-instance v2, Lcom/techno/technoui/themes/common/recents/RcPanel$7$4;

    invoke-direct {v2, p0, v0}, Lcom/techno/technoui/themes/common/recents/RcPanel$7$4;-><init>(Lcom/techno/technoui/themes/common/recents/RcPanel$7;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_1

    goto/16 :goto_0

    :cond_8
    move-object v0, v2

    goto/16 :goto_2
.end method
