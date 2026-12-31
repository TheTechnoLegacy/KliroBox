.class public Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$1;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.source "QSPanel.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;

.method constructor <init>(Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;)V
  .registers 2
  .prologue
  .line 111
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$1;->this$0:Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/view/View;)V
  .registers 3
  .prologue
  .line 114
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel$1;->this$0:Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSPanel;->closeDetail()V
  .line 115
    return-void
.end method
