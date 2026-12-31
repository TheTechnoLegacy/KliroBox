.class public Lcom/techno/technoui/themes/common/sound/SoundFx$3;
.super Ljava/lang/Object;
.implements Landroid/media/MediaPlayer$OnCompletionListener;
.source "SoundFx.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/common/sound/SoundFx;->play(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.method constructor <init>()V
  .registers 1
  .prologue
  .line 163
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onCompletion(Landroid/media/MediaPlayer;)V
  .registers 2
  .prologue
  .line 166
    invoke-virtual { p1 }, Landroid/media/MediaPlayer;->release()V
  .line 167
    return-void
.end method
