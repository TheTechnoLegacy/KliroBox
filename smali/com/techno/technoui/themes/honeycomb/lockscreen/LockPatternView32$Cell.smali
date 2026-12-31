.class public Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$Cell;
.super Ljava/lang/Object;
.source "LockPatternView32.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 9
  name = "Cell"
.end annotation

.field static sCells:[[Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$Cell;

.field column:I

.field row:I

.method static constructor <clinit>()V
  .registers 6
  .prologue
    const/4 v1, 0
    const/4 v5, 3
  .line 141
    filled-new-array { v5, v5 }, [I
    move-result-object v0
    const-class v2, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$Cell;
    invoke-static { v2, v0 }, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [[Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$Cell;
    sput-object v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$Cell;->sCells:[[Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$Cell;
    move v2, v1
  :L0
  .line 143
    if-ge v2, v5, :L3
    move v0, v1
  :L1
  .line 144
    if-ge v0, v5, :L2
  .line 145
    sget-object v3, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$Cell;->sCells:[[Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$Cell;
    aget-object v3, v3, v2
    new-instance v4, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$Cell;
    invoke-direct { v4, v2, v0 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$Cell;-><init>(II)V
    aput-object v4, v3, v0
  .line 144
    add-int/lit8 v0, v0, 1
    goto :L1
  :L2
  .line 143
    add-int/lit8 v0, v2, 1
    move v2, v0
    goto :L0
  :L3
  .line 148
    return-void
.end method

.method private constructor <init>(II)V
  .registers 3
  .prologue
  .line 154
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 155
    invoke-static { p1, p2 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$Cell;->checkRange(II)V
  .line 156
    iput p1, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$Cell;->row:I
  .line 157
    iput p2, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$Cell;->column:I
  .line 158
    return-void
.end method

.method private static checkRange(II)V
  .registers 4
  .prologue
    const/4 v0, 2
  .line 178
    if-ltz p0, :L0
    if-le p0, v0, :L1
  :L0
  .line 179
    new-instance v0, Ljava/lang/IllegalArgumentException;
    const-string v1, "row must be in range 0-2"
    invoke-direct { v0, v1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v0
  :L1
  .line 181
    if-ltz p1, :L2
    if-le p1, v0, :L3
  :L2
  .line 182
    new-instance v0, Ljava/lang/IllegalArgumentException;
    const-string v1, "column must be in range 0-2"
    invoke-direct { v0, v1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v0
  :L3
  .line 184
    return-void
.end method

.method public static declared-synchronized of(II)Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$Cell;
  .catchall { :L0 .. :L1 } :L2
  .registers 4
  .prologue
  .line 173
    const-class v1, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$Cell;
    monitor-enter v1
  :L0
    invoke-static { p0, p1 }, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$Cell;->checkRange(II)V
  .line 174
    sget-object v0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$Cell;->sCells:[[Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$Cell;
    aget-object v0, v0, p0
    aget-object v0, v0, p1
  :L1
    monitor-exit v1
    return-object v0
  :L2
  .line 173
    move-exception v0
    monitor-exit v1
    throw v0
.end method

.method public getColumn()I
  .registers 2
  .prologue
  .line 165
    iget v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$Cell;->column:I
    return v0
.end method

.method public getRow()I
  .registers 2
  .prologue
  .line 161
    iget v0, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$Cell;->row:I
    return v0
.end method

.method public toString()Ljava/lang/String;
  .registers 3
  .prologue
  .line 187
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v1, "(row="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget v1, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$Cell;->row:I
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ",clmn="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget v1, p0, Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$Cell;->column:I
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ")"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
