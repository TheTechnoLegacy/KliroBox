.class Lcom/techno/technoui/settings/about/AboutActivity$2;
.super Ljava/lang/Object;
.implements Landroid/content/DialogInterface$OnClickListener;
.source "AboutActivity.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/settings/about/AboutActivity;->showLicense()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/settings/about/AboutActivity;

.method constructor <init>(Lcom/techno/technoui/settings/about/AboutActivity;)V
  .registers 2
  .prologue
  .line 161
    iput-object p1, p0, Lcom/techno/technoui/settings/about/AboutActivity$2;->this$0:Lcom/techno/technoui/settings/about/AboutActivity;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/content/DialogInterface;I)V
  .registers 4
  .prologue
  .line 164
    iget-object v0, p0, Lcom/techno/technoui/settings/about/AboutActivity$2;->this$0:Lcom/techno/technoui/settings/about/AboutActivity;
    invoke-virtual { v0 }, Lcom/techno/technoui/settings/about/AboutActivity;->showOpenSource()V
  .line 165
    return-void
.end method
