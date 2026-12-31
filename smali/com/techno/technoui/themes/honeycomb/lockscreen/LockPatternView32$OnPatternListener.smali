.class public interface abstract Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$OnPatternListener;
.super Ljava/lang/Object;
.source "LockPatternView32.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 1545
  name = "OnPatternListener"
.end annotation

.method public abstract onPatternCellAdded(Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List",
      "<",
      "Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$Cell;",
      ">;)V"
    }
  .end annotation
.end method

.method public abstract onPatternCleared()V
.end method

.method public abstract onPatternDetected(Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List",
      "<",
      "Lcom/techno/technoui/themes/honeycomb/lockscreen/LockPatternView32$Cell;",
      ">;)V"
    }
  .end annotation
.end method

.method public abstract onPatternStart()V
.end method
