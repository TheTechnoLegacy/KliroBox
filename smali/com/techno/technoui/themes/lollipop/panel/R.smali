.class public final Lcom/techno/technoui/themes/lollipop/panel/R;
.super Ljava/lang/Object;
.source "R.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/techno/technoui/themes/lollipop/panel/R$string;,
    Lcom/techno/technoui/themes/lollipop/panel/R$layout;,
    Lcom/techno/technoui/themes/lollipop/panel/R$integer;,
    Lcom/techno/technoui/themes/lollipop/panel/R$id;,
    Lcom/techno/technoui/themes/lollipop/panel/R$fraction;,
    Lcom/techno/technoui/themes/lollipop/panel/R$drawable;,
    Lcom/techno/technoui/themes/lollipop/panel/R$dimen;,
    Lcom/techno/technoui/themes/lollipop/panel/R$color;
  }
.end annotation

.method public constructor <init>()V
  .registers 1
  .prologue
  .line 3
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static init(Landroid/content/Context;)V
  .catch Ljava/lang/IllegalAccessException; { :L2 .. :L4 } :L5
  .registers 15
  .prologue
    const/4 v1, 0
  .line 274
    invoke-virtual { p0 }, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v3
  .line 275
    const-class v0, Lcom/techno/technoui/themes/lollipop/panel/R;
    invoke-virtual { v0 }, Ljava/lang/Class;->getDeclaredClasses()[Ljava/lang/Class;
    move-result-object v4
    array-length v5, v4
    move v2, v1
  :L0
    if-ge v2, v5, :L7
    aget-object v6, v4, v2
  .line 276
    invoke-virtual { v6 }, Ljava/lang/Class;->getDeclaredFields()[Ljava/lang/reflect/Field;
    move-result-object v7
    array-length v8, v7
    move v0, v1
  :L1
    if-ge v0, v8, :L6
    aget-object v9, v7, v0
  :L2
  .line 277
    invoke-virtual { v9 }, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;
    move-result-object v10
    sget-object v11, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;
    if-ne v10, v11, :L3
    const/4 v10, 0
    invoke-virtual { p0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v11
    new-instance v12, Ljava/lang/StringBuilder;
    invoke-direct { v12 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v13, "p51_"
    invoke-virtual { v12, v13 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v12
    invoke-virtual { v9 }, Ljava/lang/reflect/Field;->getName()Ljava/lang/String;
    move-result-object v13
    invoke-virtual { v12, v13 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v12
    invoke-virtual { v12 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v12
    invoke-virtual { v6 }, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;
    move-result-object v13
    invoke-virtual { v11, v12, v13, v3 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v11
    invoke-virtual { v9, v10, v11 }, Ljava/lang/reflect/Field;->setInt(Ljava/lang/Object;I)V
  :L3
    const/4 v10, 0
    invoke-virtual { v9, v10 }, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I
    move-result v10
    if-nez v10, :L4
    const/4 v10, 0
    invoke-virtual { p0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v11
    new-instance v12, Ljava/lang/StringBuilder;
    invoke-direct { v12 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v13, "p51c_"
    invoke-virtual { v12, v13 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v12
    invoke-virtual { v9 }, Ljava/lang/reflect/Field;->getName()Ljava/lang/String;
    move-result-object v13
    invoke-virtual { v12, v13 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v12
    invoke-virtual { v12 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v12
    invoke-virtual { v6 }, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;
    move-result-object v13
    invoke-virtual { v11, v12, v13, v3 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v11
    invoke-virtual { v9, v10, v11 }, Ljava/lang/reflect/Field;->setInt(Ljava/lang/Object;I)V
  :L4
  .line 276
    add-int/lit8 v0, v0, 1
    goto :L1
  :L5
  .line 277
    move-exception v0
    new-instance v1, Ljava/lang/RuntimeException;
    invoke-direct { v1, v0 }, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V
    throw v1
  :L6
  .line 275
    add-int/lit8 v0, v2, 1
    move v2, v0
    goto :L0
  :L7
  .line 280
    return-void
.end method
