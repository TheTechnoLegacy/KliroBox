.class public Lcom/techno/technoui/themes/common/sound/SoundFx$2;
.super Landroid/database/ContentObserver;
.source "SoundFx.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/common/sound/SoundFx;->start(Landroid/content/Context;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.method constructor <init>(Landroid/os/Handler;)V
  .registers 2
  .prologue
  .line 58
    invoke-direct { p0, p1 }, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V
    return-void
.end method

.method public onChange(Z)V
  .registers 2
  .prologue
  .line 61
    invoke-static { }, Lcom/techno/technoui/themes/common/sound/SoundFx;->checkShot()V
  .line 62
    return-void
.end method
