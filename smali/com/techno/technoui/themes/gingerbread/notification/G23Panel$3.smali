.class public Lcom/techno/technoui/themes/gingerbread/notification/G23Panel$3;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnTouchListener;
.source "G23Panel.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;-><init>(Landroid/accessibilityservice/AccessibilityService;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;

.method constructor <init>(Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;)V
  .registers 2
  .prologue
  .line 149
    iput-object p1, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel$3;->this$0:Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
  .registers 4
  .prologue
  .line 153
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel$3;->this$0:Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;
    invoke-virtual { v0, p2 }, Lcom/techno/technoui/themes/gingerbread/notification/G23Panel;->interceptTouchEvent(Landroid/view/MotionEvent;)Z
  .line 154
    const/4 v0, 1
    return v0
.end method
