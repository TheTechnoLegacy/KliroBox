.class public Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44$2;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "KeyguardWidgetPager44.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->onAddView(Landroid/view/View;I)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;

.field final synthetic val$appWidgetId:I

.field final synthetic val$index:I

.field final synthetic val$pagesRange:[I

.method constructor <init>(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;II[I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 5
  .prologue
  .line 282
    iput-object p1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44$2;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;
    iput p2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44$2;->val$appWidgetId:I
    iput p3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44$2;->val$index:I
    iput-object p4, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44$2;->val$pagesRange:[I
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 6
  .prologue
  .line 285
    iget-object v0, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44$2;->this$0:Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;
    invoke-static { v0 }, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;->access$000(Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44;)Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;
    move-result-object v0
    iget v1, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44$2;->val$appWidgetId:I
    iget v2, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44$2;->val$index:I
    iget-object v3, p0, Lcom/techno/technoui/themes/keylimepie/lockscreen/KeyguardWidgetPager44$2;->val$pagesRange:[I
    const/4 v4, 0
    aget v3, v3, v4
    sub-int/2addr v2, v3
    invoke-virtual { v0, v1, v2 }, Lcom/techno/technoui/themes/common/lockscreen/LockPatternUtils;->addAppWidget(II)V
  .line 286
    return-void
.end method
