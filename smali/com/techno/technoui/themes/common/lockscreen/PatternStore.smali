.class public final Lcom/techno/technoui/themes/common/lockscreen/PatternStore;
.super Ljava/lang/Object;
.source "PatternStore.java"

.field final static KEY_ENABLED:Ljava/lang/String; = "lock_pattern_enabled"

.field final static KEY_HASH:Ljava/lang/String; = "lock_pattern_hash"

.field final static MIN_LENGTH:I = 4

.method private constructor <init>()V
  .registers 1
  .prologue
  .line 15
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 16
    return-void
.end method

.method public static active(Landroid/content/Context;)Z
  .registers 5
  .prologue
    const/4 v0, 0
  .line 83
    invoke-static { p0 }, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v1
  .line 84
    const-string v2, "lock_pattern_enabled"
    invoke-interface { v1, v2, v0 }, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v2
    if-eqz v2, :L0
    const-string v2, "lock_pattern_hash"
    const/4 v3, 0
    invoke-interface { v1, v2, v3 }, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    if-eqz v1, :L0
    const/4 v0, 1
  :L0
    return v0
.end method

.method static check(Landroid/content/Context;Ljava/util/List;)Z
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/content/Context;",
      "Ljava/util/List",
      "<",
      "Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$Cell;",
      ">;)Z"
    }
  .end annotation
  .registers 5
  .prologue
  .line 92
    invoke-static { p0 }, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    const-string v1, "lock_pattern_hash"
    const/4 v2, 0
    invoke-interface { v0, v1, v2 }, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
  .line 93
    invoke-static { p1 }, Lcom/techno/technoui/themes/common/lockscreen/PatternStore;->hash(Ljava/util/List;)[B
    move-result-object v1
  .line 94
    if-eqz v0, :L1
    if-eqz v1, :L1
    invoke-static { v1 }, Lcom/techno/technoui/themes/common/lockscreen/PatternStore;->hex([B)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L1
    const/4 v0, 1
  :L0
    return v0
  :L1
    const/4 v0, 0
    goto :L0
.end method

.method static check(Landroid/content/Context;[I)Z
  .registers 5
  .prologue
  .line 51
    invoke-static { p0 }, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    const-string v1, "lock_pattern_hash"
    const/4 v2, 0
    invoke-interface { v0, v1, v2 }, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
  .line 52
    invoke-static { p1 }, Lcom/techno/technoui/themes/common/lockscreen/PatternStore;->hash([I)[B
    move-result-object v1
  .line 53
    if-eqz v0, :L1
    if-eqz v1, :L1
    invoke-static { v1 }, Lcom/techno/technoui/themes/common/lockscreen/PatternStore;->hex([B)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L1
    const/4 v0, 1
  :L0
    return v0
  :L1
    const/4 v0, 0
    goto :L0
.end method

.method static has(Landroid/content/Context;)Z
  .registers 4
  .prologue
  .line 78
    invoke-static { p0 }, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    const-string v1, "lock_pattern_hash"
    const/4 v2, 0
    invoke-interface { v0, v1, v2 }, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    if-eqz v0, :L1
    const/4 v0, 1
  :L0
    return v0
  :L1
    const/4 v0, 0
    goto :L0
.end method

.method public static hash(Ljava/util/List;)[B
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List",
      "<",
      "Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$Cell;",
      ">;)[B"
    }
  .end annotation
  .catch Ljava/lang/Throwable; { :L0 .. :L3 } :L5
  .registers 5
  :L0
  .prologue
  .line 58
    invoke-interface { p0 }, Ljava/util/List;->size()I
    move-result v0
    new-array v2, v0, [B
  .line 59
    const/4 v0, 0
    move v1, v0
  :L1
    array-length v0, v2
    if-ge v1, v0, :L2
  .line 60
    invoke-interface { p0, v1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$Cell;
  .line 61
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$Cell;->getRow()I
    move-result v3
    mul-int/lit8 v3, v3, 3
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$Cell;->getColumn()I
    move-result v0
    add-int/2addr v0, v3
    int-to-byte v0, v0
    aput-byte v0, v2, v1
  .line 59
    add-int/lit8 v0, v1, 1
    move v1, v0
    goto :L1
  :L2
  .line 63
    const-string v0, "SHA-1"
    invoke-static { v0 }, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;
    move-result-object v0
    invoke-virtual { v0, v2 }, Ljava/security/MessageDigest;->digest([B)[B
  :L3
    move-result-object v0
  :L4
  .line 65
    return-object v0
  :L5
  .line 64
    move-exception v0
  .line 65
    const/4 v0, 0
    goto :L4
.end method

.method static hash([I)[B
  .catch Ljava/lang/Throwable; { :L0 .. :L3 } :L5
  .registers 4
  :L0
  .prologue
  .line 36
    array-length v0, p0
    new-array v1, v0, [B
  .line 37
    const/4 v0, 0
  :L1
    array-length v2, v1
    if-ge v0, v2, :L2
  .line 38
    aget v2, p0, v0
    int-to-byte v2, v2
    aput-byte v2, v1, v0
  .line 37
    add-int/lit8 v0, v0, 1
    goto :L1
  :L2
  .line 40
    const-string v0, "SHA-1"
    invoke-static { v0 }, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;
    move-result-object v0
    invoke-virtual { v0, v1 }, Ljava/security/MessageDigest;->digest([B)[B
  :L3
    move-result-object v0
  :L4
  .line 42
    return-object v0
  :L5
  .line 41
    move-exception v0
  .line 42
    const/4 v0, 0
    goto :L4
.end method

.method private static hex([B)Ljava/lang/String;
  .registers 8
  .prologue
    const/4 v1, 0
  .line 70
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
  .line 71
    array-length v3, p0
    move v0, v1
  :L0
    if-ge v0, v3, :L1
    aget-byte v4, p0, v0
  .line 72
    const-string v5, "%02x"
    const/4 v6, 1
    new-array v6, v6, [Ljava/lang/Object;
    invoke-static { v4 }, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;
    move-result-object v4
    aput-object v4, v6, v1
    invoke-static { v5, v6 }, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v4
    invoke-virtual { v2, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  .line 71
    add-int/lit8 v0, v0, 1
    goto :L0
  :L1
  .line 74
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method static idx(Ljava/util/List;)[I
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List",
      "<",
      "Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$Cell;",
      ">;)[I"
    }
  .end annotation
  .registers 5
  .prologue
  .line 19
    invoke-interface { p0 }, Ljava/util/List;->size()I
    move-result v0
    new-array v2, v0, [I
  .line 20
    const/4 v0, 0
    move v1, v0
  :L0
    array-length v0, v2
    if-ge v1, v0, :L1
  .line 21
    invoke-interface { p0, v1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$Cell;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$Cell;->getRow()I
    move-result v0
    mul-int/lit8 v3, v0, 3
    invoke-interface { p0, v1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$Cell;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$Cell;->getColumn()I
    move-result v0
    add-int/2addr v0, v3
    aput v0, v2, v1
  .line 20
    add-int/lit8 v0, v1, 1
    move v1, v0
    goto :L0
  :L1
  .line 23
    return-object v2
.end method

.method static idx51(Ljava/util/List;)[I
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List",
      "<",
      "Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$Cell;",
      ">;)[I"
    }
  .end annotation
  .registers 5
  .prologue
  .line 27
    invoke-interface { p0 }, Ljava/util/List;->size()I
    move-result v0
    new-array v2, v0, [I
  .line 28
    const/4 v0, 0
    move v1, v0
  :L0
    array-length v0, v2
    if-ge v1, v0, :L1
  .line 29
    invoke-interface { p0, v1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$Cell;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$Cell;->getRow()I
    move-result v0
    mul-int/lit8 v3, v0, 3
    invoke-interface { p0, v1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$Cell;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/lockscreen/LockPatternView51$Cell;->getColumn()I
    move-result v0
    add-int/2addr v0, v3
    aput v0, v2, v1
  .line 28
    add-int/lit8 v0, v1, 1
    move v1, v0
    goto :L0
  :L1
  .line 31
    return-object v2
.end method

.method public static save(Landroid/content/Context;Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/content/Context;",
      "Ljava/util/List",
      "<",
      "Lcom/techno/technoui/themes/jellybean/lockscreen/LockPatternView42$Cell;",
      ">;)V"
    }
  .end annotation
  .registers 5
  .prologue
  .line 88
    invoke-static { p0 }, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    invoke-interface { v0 }, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    const-string v1, "lock_pattern_hash"
    invoke-static { p1 }, Lcom/techno/technoui/themes/common/lockscreen/PatternStore;->hash(Ljava/util/List;)[B
    move-result-object v2
    invoke-static { v2 }, Lcom/techno/technoui/themes/common/lockscreen/PatternStore;->hex([B)Ljava/lang/String;
    move-result-object v2
    invoke-interface { v0, v1, v2 }, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    const-string v1, "lock_pattern_enabled"
    const/4 v2, 1
    invoke-interface { v0, v1, v2 }, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    invoke-interface { v0 }, Landroid/content/SharedPreferences$Editor;->apply()V
  .line 89
    return-void
.end method

.method static save(Landroid/content/Context;[I)V
  .registers 5
  .prologue
  .line 47
    invoke-static { p0 }, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    invoke-interface { v0 }, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    const-string v1, "lock_pattern_hash"
    invoke-static { p1 }, Lcom/techno/technoui/themes/common/lockscreen/PatternStore;->hash([I)[B
    move-result-object v2
    invoke-static { v2 }, Lcom/techno/technoui/themes/common/lockscreen/PatternStore;->hex([B)Ljava/lang/String;
    move-result-object v2
    invoke-interface { v0, v1, v2 }, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    const-string v1, "lock_pattern_enabled"
    const/4 v2, 1
    invoke-interface { v0, v1, v2 }, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    invoke-interface { v0 }, Landroid/content/SharedPreferences$Editor;->apply()V
  .line 48
    return-void
.end method
