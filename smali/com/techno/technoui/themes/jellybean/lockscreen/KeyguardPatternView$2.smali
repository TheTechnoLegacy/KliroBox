.class public Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardPatternView$2;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.source "KeyguardPatternView.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardPatternView;->onFinishInflate()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardPatternView;

.method constructor <init>(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardPatternView;)V
  .registers 2
  .prologue
  .line 123
    iput-object p1, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardPatternView$2;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardPatternView;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/view/View;)V
  .registers 3
  .prologue
  .line 125
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardPatternView$2;->this$0:Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardPatternView;
    invoke-static { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardPatternView;->access$200(Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardPatternView;)Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardSecurityCallback;
    move-result-object v0
    invoke-interface { v0 }, Lcom/techno/technoui/themes/jellybean/lockscreen/KeyguardSecurityCallback;->showBackupSecurity()V
  .line 126
    return-void
.end method
