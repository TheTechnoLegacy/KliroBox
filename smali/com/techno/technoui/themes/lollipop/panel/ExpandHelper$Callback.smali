.class public interface abstract Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper$Callback;
.super Ljava/lang/Object;
.source "ExpandHelper.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/lollipop/panel/ExpandHelper;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 1545
  name = "Callback"
.end annotation

.method public abstract canChildBeExpanded(Landroid/view/View;)Z
.end method

.method public abstract expansionStateChanged(Z)V
.end method

.method public abstract getChildAtPosition(FF)Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;
.end method

.method public abstract getChildAtRawPosition(FF)Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;
.end method

.method public abstract setUserExpandedChild(Landroid/view/View;Z)V
.end method

.method public abstract setUserLockedChild(Landroid/view/View;Z)V
.end method
