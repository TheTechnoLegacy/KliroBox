.class public interface abstract Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$Host;
.super Ljava/lang/Object;
.source "QSTile.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 1545
  name = "Host"
.end annotation
.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$Host$Callback;
  }
.end annotation

.method public abstract collapsePanels()V
.end method

.method public abstract getContext()Landroid/content/Context;
.end method

.method public abstract getLooper()Landroid/os/Looper;
.end method

.method public abstract getTiles()Ljava/util/Collection;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/Collection",
      "<",
      "Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile",
      "<*>;>;"
    }
  .end annotation
.end method

.method public abstract setCallback(Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$Host$Callback;)V
.end method

.method public abstract startSettingsActivity(Landroid/content/Intent;)V
.end method

.method public abstract warn(Ljava/lang/String;Ljava/lang/Throwable;)V
.end method
