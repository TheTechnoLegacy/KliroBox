.class public final Lcom/techno/technoui/themes/keylimepie/recents/TaskDescription44;
.super Ljava/lang/Object;
.source "TaskDescription44.java"

.field final description:Ljava/lang/CharSequence;

.field final intent:Landroid/content/Intent;

.field item:Lcom/techno/technoui/themes/common/recents/RcItem;

.field private mIcon:Landroid/graphics/drawable/Drawable;

.field private mLabel:Ljava/lang/CharSequence;

.field private mLoaded:Z

.field private mThumbnail:Landroid/graphics/drawable/Drawable;

.field final packageName:Ljava/lang/String;

.field final persistentTaskId:I

.field final resolveInfo:Landroid/content/pm/ResolveInfo;

.field final taskId:I

.method public constructor <init>()V
  .registers 3
  .prologue
    const/4 v1, -1
    const/4 v0, 0
  .line 38
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 39
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/TaskDescription44;->resolveInfo:Landroid/content/pm/ResolveInfo;
  .line 40
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/TaskDescription44;->intent:Landroid/content/Intent;
  .line 41
    iput v1, p0, Lcom/techno/technoui/themes/keylimepie/recents/TaskDescription44;->taskId:I
  .line 42
    iput v1, p0, Lcom/techno/technoui/themes/keylimepie/recents/TaskDescription44;->persistentTaskId:I
  .line 44
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/TaskDescription44;->description:Ljava/lang/CharSequence;
  .line 45
    iput-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/TaskDescription44;->packageName:Ljava/lang/String;
  .line 46
    return-void
.end method

.method public constructor <init>(IILandroid/content/pm/ResolveInfo;Landroid/content/Intent;Ljava/lang/String;Ljava/lang/CharSequence;)V
  .registers 7
  .prologue
  .line 28
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 29
    iput-object p3, p0, Lcom/techno/technoui/themes/keylimepie/recents/TaskDescription44;->resolveInfo:Landroid/content/pm/ResolveInfo;
  .line 30
    iput-object p4, p0, Lcom/techno/technoui/themes/keylimepie/recents/TaskDescription44;->intent:Landroid/content/Intent;
  .line 31
    iput p1, p0, Lcom/techno/technoui/themes/keylimepie/recents/TaskDescription44;->taskId:I
  .line 32
    iput p2, p0, Lcom/techno/technoui/themes/keylimepie/recents/TaskDescription44;->persistentTaskId:I
  .line 34
    iput-object p6, p0, Lcom/techno/technoui/themes/keylimepie/recents/TaskDescription44;->description:Ljava/lang/CharSequence;
  .line 35
    iput-object p5, p0, Lcom/techno/technoui/themes/keylimepie/recents/TaskDescription44;->packageName:Ljava/lang/String;
  .line 36
    return-void
.end method

.method public getIcon()Landroid/graphics/drawable/Drawable;
  .registers 2
  .prologue
  .line 70
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/TaskDescription44;->mIcon:Landroid/graphics/drawable/Drawable;
    return-object v0
.end method

.method public getLabel()Ljava/lang/CharSequence;
  .registers 2
  .prologue
  .line 62
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/TaskDescription44;->mLabel:Ljava/lang/CharSequence;
    return-object v0
.end method

.method public getThumbnail()Landroid/graphics/drawable/Drawable;
  .registers 2
  .prologue
  .line 82
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/TaskDescription44;->mThumbnail:Landroid/graphics/drawable/Drawable;
    return-object v0
.end method

.method public isLoaded()Z
  .registers 2
  .prologue
  .line 53
    iget-boolean v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/TaskDescription44;->mLoaded:Z
    return v0
.end method

.method public isNull()Z
  .registers 2
  .prologue
  .line 57
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/TaskDescription44;->resolveInfo:Landroid/content/pm/ResolveInfo;
    if-nez v0, :L1
    const/4 v0, 1
  :L0
    return v0
  :L1
    const/4 v0, 0
    goto :L0
.end method

.method public setIcon(Landroid/graphics/drawable/Drawable;)V
  .registers 2
  .prologue
  .line 74
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/recents/TaskDescription44;->mIcon:Landroid/graphics/drawable/Drawable;
  .line 75
    return-void
.end method

.method public setLabel(Ljava/lang/CharSequence;)V
  .registers 2
  .prologue
  .line 66
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/recents/TaskDescription44;->mLabel:Ljava/lang/CharSequence;
  .line 67
    return-void
.end method

.method public setLoaded(Z)V
  .registers 2
  .prologue
  .line 49
    iput-boolean p1, p0, Lcom/techno/technoui/themes/keylimepie/recents/TaskDescription44;->mLoaded:Z
  .line 50
    return-void
.end method

.method public setThumbnail(Landroid/graphics/drawable/Drawable;)V
  .registers 2
  .prologue
  .line 78
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/recents/TaskDescription44;->mThumbnail:Landroid/graphics/drawable/Drawable;
  .line 79
    return-void
.end method
