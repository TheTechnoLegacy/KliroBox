.class public Lcom/techno/technoui/themes/common/lowbattery/LbSound$1;
.super Ljava/lang/Object;
.implements Landroid/media/MediaPlayer$OnCompletionListener;
.source "LbSound.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/common/lowbattery/LbSound;->play(Landroid/content/Context;)Z
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.method constructor <init>()V
  .registers 1
  .prologue
  .line 67
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onCompletion(Landroid/media/MediaPlayer;)V
  .registers 2
  .prologue
  .line 70
    invoke-virtual { p1 }, Landroid/media/MediaPlayer;->release()V
  .line 71
    return-void
.end method
