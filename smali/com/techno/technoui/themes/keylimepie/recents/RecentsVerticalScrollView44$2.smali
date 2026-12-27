.class public Lcom/techno/technoui/themes/keylimepie/recents/RecentsVerticalScrollView44$2;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.source "RecentsVerticalScrollView44.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/keylimepie/recents/RecentsVerticalScrollView44;->update()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/keylimepie/recents/RecentsVerticalScrollView44;

.method constructor <init>(Lcom/techno/technoui/themes/keylimepie/recents/RecentsVerticalScrollView44;)V
  .registers 2
  .prologue
  .line 111
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsVerticalScrollView44$2;->this$0:Lcom/techno/technoui/themes/keylimepie/recents/RecentsVerticalScrollView44;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/view/View;)V
  .registers 3
  .prologue
  .line 113
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/recents/RecentsVerticalScrollView44$2;->this$0:Lcom/techno/technoui/themes/keylimepie/recents/RecentsVerticalScrollView44;
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsVerticalScrollView44;->access$000(Lcom/techno/technoui/themes/keylimepie/recents/RecentsVerticalScrollView44;)Lcom/techno/technoui/themes/keylimepie/recents/RecentsCallback44;
    move-result-object v0
    invoke-interface { v0 }, Lcom/techno/technoui/themes/keylimepie/recents/RecentsCallback44;->dismiss()V
  .line 114
    return-void
.end method
