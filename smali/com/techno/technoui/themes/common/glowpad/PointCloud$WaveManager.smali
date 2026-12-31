.class public Lcom/techno/technoui/themes/common/glowpad/PointCloud$WaveManager;
.super Ljava/lang/Object;
.source "PointCloud.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/common/glowpad/PointCloud;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 1
  name = "WaveManager"
.end annotation

.field private alpha:F

.field private radius:F

.field final synthetic this$0:Lcom/techno/technoui/themes/common/glowpad/PointCloud;

.field private width:F

.method public constructor <init>(Lcom/techno/technoui/themes/common/glowpad/PointCloud;)V
  .registers 3
  .prologue
  .line 45
    iput-object p1, p0, Lcom/techno/technoui/themes/common/glowpad/PointCloud$WaveManager;->this$0:Lcom/techno/technoui/themes/common/glowpad/PointCloud;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 46
    const/high16 v0, 0x42480000
    iput v0, p0, Lcom/techno/technoui/themes/common/glowpad/PointCloud$WaveManager;->radius:F
  .line 47
    const/high16 v0, 0x43480000
    iput v0, p0, Lcom/techno/technoui/themes/common/glowpad/PointCloud$WaveManager;->width:F
  .line 48
    const/4 v0, 0
    iput v0, p0, Lcom/techno/technoui/themes/common/glowpad/PointCloud$WaveManager;->alpha:F
    return-void
.end method

.method static synthetic access$400(Lcom/techno/technoui/themes/common/glowpad/PointCloud$WaveManager;)F
  .registers 2
  .prologue
  .line 45
    iget v0, p0, Lcom/techno/technoui/themes/common/glowpad/PointCloud$WaveManager;->radius:F
    return v0
.end method

.method static synthetic access$500(Lcom/techno/technoui/themes/common/glowpad/PointCloud$WaveManager;)F
  .registers 2
  .prologue
  .line 45
    iget v0, p0, Lcom/techno/technoui/themes/common/glowpad/PointCloud$WaveManager;->width:F
    return v0
.end method

.method static synthetic access$600(Lcom/techno/technoui/themes/common/glowpad/PointCloud$WaveManager;)F
  .registers 2
  .prologue
  .line 45
    iget v0, p0, Lcom/techno/technoui/themes/common/glowpad/PointCloud$WaveManager;->alpha:F
    return v0
.end method

.method public getAlpha()F
  .registers 2
  .prologue
  .line 62
    iget v0, p0, Lcom/techno/technoui/themes/common/glowpad/PointCloud$WaveManager;->alpha:F
    return v0
.end method

.method public getRadius()F
  .registers 2
  .prologue
  .line 54
    iget v0, p0, Lcom/techno/technoui/themes/common/glowpad/PointCloud$WaveManager;->radius:F
    return v0
.end method

.method public setAlpha(F)V
  .registers 2
  .prologue
  .line 58
    iput p1, p0, Lcom/techno/technoui/themes/common/glowpad/PointCloud$WaveManager;->alpha:F
  .line 59
    return-void
.end method

.method public setRadius(F)V
  .registers 2
  .prologue
  .line 50
    iput p1, p0, Lcom/techno/technoui/themes/common/glowpad/PointCloud$WaveManager;->radius:F
  .line 51
    return-void
.end method
