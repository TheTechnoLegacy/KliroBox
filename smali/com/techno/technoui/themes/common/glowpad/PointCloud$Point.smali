.class public Lcom/techno/technoui/themes/common/glowpad/PointCloud$Point;
.super Ljava/lang/Object;
.source "PointCloud.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/common/glowpad/PointCloud;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = "Point"
.end annotation

.field radius:F

.field final synthetic this$0:Lcom/techno/technoui/themes/common/glowpad/PointCloud;

.field x:F

.field y:F

.method public constructor <init>(Lcom/techno/technoui/themes/common/glowpad/PointCloud;FFF)V
  .registers 5
  .prologue
  .line 110
    iput-object p1, p0, Lcom/techno/technoui/themes/common/glowpad/PointCloud$Point;->this$0:Lcom/techno/technoui/themes/common/glowpad/PointCloud;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 111
    iput p2, p0, Lcom/techno/technoui/themes/common/glowpad/PointCloud$Point;->x:F
  .line 112
    iput p3, p0, Lcom/techno/technoui/themes/common/glowpad/PointCloud$Point;->y:F
  .line 113
    iput p4, p0, Lcom/techno/technoui/themes/common/glowpad/PointCloud$Point;->radius:F
  .line 114
    return-void
.end method
