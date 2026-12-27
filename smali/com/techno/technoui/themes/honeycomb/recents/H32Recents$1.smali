.class public Lcom/techno/technoui/themes/honeycomb/recents/H32Recents$1;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.source "H32Recents.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;-><init>(Landroid/accessibilityservice/AccessibilityService;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;

.method constructor <init>(Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;)V
  .registers 2
  .prologue
  .line 85
    iput-object p1, p0, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents$1;->this$0:Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/view/View;)V
  .registers 4
  .prologue
  .line 88
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents$1;->this$0:Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/honeycomb/recents/H32Recents;->hide(Z)V
  .line 89
    return-void
.end method
