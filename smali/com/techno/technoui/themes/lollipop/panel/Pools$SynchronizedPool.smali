.class public Lcom/techno/technoui/themes/lollipop/panel/Pools$SynchronizedPool;
.super Ljava/lang/Object;
.source "Pools.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/lollipop/panel/Pools;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 9
  name = "SynchronizedPool"
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "<T:",
    "Ljava/lang/Object;",
    ">",
    "Ljava/lang/Object;"
  }
.end annotation

.field private n:I

.field private final pool:[Ljava/lang/Object;

.method public constructor <init>(I)V
  .registers 3
  .prologue
  .line 13
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    new-array v0, p1, [Ljava/lang/Object;
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/Pools$SynchronizedPool;->pool:[Ljava/lang/Object;
    return-void
.end method

.method public declared-synchronized acquire()Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()TT;"
    }
  .end annotation
  .catchall { :L0 .. :L1 } :L5
  .catchall { :L3 .. :L4 } :L5
  .registers 5
  .prologue
    const/4 v0, 0
  .line 14
    monitor-enter p0
  :L0
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/Pools$SynchronizedPool;->n:I
  :L1
    if-nez v1, :L3
  :L2
    monitor-exit p0
    return-object v0
  :L3
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/Pools$SynchronizedPool;->pool:[Ljava/lang/Object;
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/Pools$SynchronizedPool;->n:I
    add-int/lit8 v1, v1, -1
    iput v1, p0, Lcom/techno/technoui/themes/lollipop/panel/Pools$SynchronizedPool;->n:I
    aget-object v0, v0, v1
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/Pools$SynchronizedPool;->pool:[Ljava/lang/Object;
    iget v2, p0, Lcom/techno/technoui/themes/lollipop/panel/Pools$SynchronizedPool;->n:I
    const/4 v3, 0
    aput-object v3, v1, v2
  :L4
    goto :L2
  :L5
    move-exception v0
    monitor-exit p0
    throw v0
.end method

.method public declared-synchronized release(Ljava/lang/Object;)Z
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TT;)Z"
    }
  .end annotation
  .catchall { :L0 .. :L1 } :L5
  .catchall { :L3 .. :L4 } :L5
  .registers 5
  .prologue
  .line 15
    monitor-enter p0
  :L0
    iget v0, p0, Lcom/techno/technoui/themes/lollipop/panel/Pools$SynchronizedPool;->n:I
    iget-object v1, p0, Lcom/techno/technoui/themes/lollipop/panel/Pools$SynchronizedPool;->pool:[Ljava/lang/Object;
    array-length v1, v1
  :L1
    if-lt v0, v1, :L3
    const/4 v0, 0
  :L2
    monitor-exit p0
    return v0
  :L3
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/Pools$SynchronizedPool;->pool:[Ljava/lang/Object;
    iget v1, p0, Lcom/techno/technoui/themes/lollipop/panel/Pools$SynchronizedPool;->n:I
    add-int/lit8 v2, v1, 1
    iput v2, p0, Lcom/techno/technoui/themes/lollipop/panel/Pools$SynchronizedPool;->n:I
    aput-object p1, v0, v1
  :L4
    const/4 v0, 1
    goto :L2
  :L5
    move-exception v0
    monitor-exit p0
    throw v0
.end method
