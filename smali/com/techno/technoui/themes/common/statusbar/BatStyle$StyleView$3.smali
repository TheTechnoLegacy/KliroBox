.class public Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView$3;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "BatStyle.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->onSharedPreferenceChanged(Landroid/content/SharedPreferences;Ljava/lang/String;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;

.method constructor <init>(Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;)V
  .registers 2
  .prologue
  .line 200
    iput-object p1, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView$3;->this$0:Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 2
  .prologue
  .line 203
    iget-object v0, p0, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView$3;->this$0:Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/common/statusbar/BatStyle$StyleView;->apply()V
  .line 204
    return-void
.end method
