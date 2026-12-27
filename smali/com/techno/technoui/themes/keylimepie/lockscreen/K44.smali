.class public final Lcom/techno/technoui/themes/keylimepie/lockscreen/K44;
.super Ljava/lang/Object;
.source "K44.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/techno/technoui/themes/keylimepie/lockscreen/K44$Attrs;
  }
.end annotation

.field static ctx:Landroid/content/Context;

.field static pkg:Ljava/lang/String;

.field static res:Landroid/content/res/Resources;

.method private constructor <init>()V
  .registers 1
  .prologue
  .line 17
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 18
    return-void
.end method

.method static bool(Ljava/lang/String;)I
  .registers 5
  .prologue
  .line 39
    sget-object v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/K44;->res:Landroid/content/res/Resources;
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "kg44_"
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    const-string v2, "bool"
    sget-object v3, Lcom/techno/technoui/themes/keylimepie/lockscreen/K44;->pkg:Ljava/lang/String;
    invoke-virtual { v0, v1, v2, v3 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    return v0
.end method

.method static color(Ljava/lang/String;)I
  .registers 5
  .prologue
  .line 51
    sget-object v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/K44;->res:Landroid/content/res/Resources;
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "kg44_"
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    const-string v2, "color"
    sget-object v3, Lcom/techno/technoui/themes/keylimepie/lockscreen/K44;->pkg:Ljava/lang/String;
    invoke-virtual { v0, v1, v2, v3 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    return v0
.end method

.method static dimen(Ljava/lang/String;)I
  .registers 5
  .prologue
  .line 35
    sget-object v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/K44;->res:Landroid/content/res/Resources;
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "kg44_"
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    const-string v2, "dimen"
    sget-object v3, Lcom/techno/technoui/themes/keylimepie/lockscreen/K44;->pkg:Ljava/lang/String;
    invoke-virtual { v0, v1, v2, v3 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    return v0
.end method

.method static dp(Landroid/content/res/Resources;Ljava/lang/String;)I
  .registers 3
  .prologue
  .line 59
    invoke-static { p1 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/K44;->dimen(Ljava/lang/String;)I
    move-result v0
    invoke-virtual { p0, v0 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v0
    return v0
.end method

.method static drawable(Ljava/lang/String;)I
  .registers 5
  .prologue
  .line 43
    sget-object v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/K44;->res:Landroid/content/res/Resources;
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "i44_"
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    const-string v2, "drawable"
    sget-object v3, Lcom/techno/technoui/themes/keylimepie/lockscreen/K44;->pkg:Ljava/lang/String;
    invoke-virtual { v0, v1, v2, v3 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    return v0
.end method

.method static id(Ljava/lang/String;)I
  .registers 4
  .prologue
  .line 27
    sget-object v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/K44;->res:Landroid/content/res/Resources;
    const-string v1, "id"
    sget-object v2, Lcom/techno/technoui/themes/keylimepie/lockscreen/K44;->pkg:Ljava/lang/String;
    invoke-virtual { v0, p0, v1, v2 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    return v0
.end method

.method public static init(Landroid/content/Context;)V
  .registers 2
  .prologue
  .line 21
    invoke-virtual { p0 }, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;
    move-result-object v0
    if-eqz v0, :L1
    invoke-virtual { p0 }, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;
    move-result-object v0
  :L0
    sput-object v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/K44;->ctx:Landroid/content/Context;
  .line 22
    invoke-virtual { p0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    sput-object v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/K44;->res:Landroid/content/res/Resources;
  .line 23
    invoke-virtual { p0 }, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v0
    sput-object v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/K44;->pkg:Ljava/lang/String;
  .line 24
    return-void
  :L1
    move-object v0, p0
  .line 21
    goto :L0
.end method

.method public static layout(Ljava/lang/String;)I
  .registers 5
  .prologue
  .line 47
    sget-object v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/K44;->res:Landroid/content/res/Resources;
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "l44_"
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    const-string v2, "layout"
    sget-object v3, Lcom/techno/technoui/themes/keylimepie/lockscreen/K44;->pkg:Ljava/lang/String;
    invoke-virtual { v0, v1, v2, v3 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    return v0
.end method

.method static str(Ljava/lang/String;)I
  .registers 5
  .prologue
  .line 31
    sget-object v0, Lcom/techno/technoui/themes/keylimepie/lockscreen/K44;->res:Landroid/content/res/Resources;
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "kg44_"
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    const-string v2, "string"
    sget-object v3, Lcom/techno/technoui/themes/keylimepie/lockscreen/K44;->pkg:Ljava/lang/String;
    invoke-virtual { v0, v1, v2, v3 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    return v0
.end method

.method static style(Ljava/lang/String;)I
  .registers 2
  .prologue
  .line 55
    const/4 v0, 0
    return v0
.end method
