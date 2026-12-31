.class public Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$StackScrollAlgorithmState;
.super Ljava/lang/Object;
.source "StackScrollAlgorithm.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = "StackScrollAlgorithmState"
.end annotation

.field public itemsInBottomStack:F

.field public itemsInTopStack:F

.field public lastTopStackIndex:I

.field public partialInBottom:F

.field public partialInTop:F

.field public scrollY:I

.field public scrolledPixelsTop:F

.field final synthetic this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;

.field public final visibleChildren:Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/ArrayList",
      "<",
      "Lcom/techno/technoui/themes/lollipop/panel/statusbar/ExpandableView;",
      ">;"
    }
  .end annotation
.end field

.method constructor <init>(Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;)V
  .registers 3
  .prologue
  .line 840
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$StackScrollAlgorithmState;->this$0:Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 880
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/statusbar/stack/StackScrollAlgorithm$StackScrollAlgorithmState;->visibleChildren:Ljava/util/ArrayList;
    return-void
.end method
