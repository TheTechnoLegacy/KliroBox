.class public Lcom/techno/technoui/themes/common/glowpad/PointCloud$GlowManager;
.super Ljava/lang/Object;
.source "PointCloud.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/common/glowpad/PointCloud;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 1
  name = "GlowManager"
.end annotation

.field private alpha:F

.field private radius:F

.field final synthetic this$0:Lcom/techno/technoui/themes/common/glowpad/PointCloud;

.field private x:F

.field private y:F

.method public constructor <init>(Lcom/techno/technoui/themes/common/glowpad/PointCloud;)V
  .registers 3
  .prologue
    const/4 v0, 0
  .line 66
    iput-object p1, p0, Lcom/techno/technoui/themes/common/glowpad/PointCloud$GlowManager;->this$0:Lcom/techno/technoui/themes/common/glowpad/PointCloud;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 69
    iput v0, p0, Lcom/techno/technoui/themes/common/glowpad/PointCloud$GlowManager;->radius:F
  .line 70
    iput v0, p0, Lcom/techno/technoui/themes/common/glowpad/PointCloud$GlowManager;->alpha:F
    return-void
.end method

.method static synthetic access$000(Lcom/techno/technoui/themes/common/glowpad/PointCloud$GlowManager;)F
  .registers 2
  .prologue
  .line 66
    iget v0, p0, Lcom/techno/technoui/themes/common/glowpad/PointCloud$GlowManager;->x:F
    return v0
.end method

.method static synthetic access$100(Lcom/techno/technoui/themes/common/glowpad/PointCloud$GlowManager;)F
  .registers 2
  .prologue
  .line 66
    iget v0, p0, Lcom/techno/technoui/themes/common/glowpad/PointCloud$GlowManager;->y:F
    return v0
.end method

.method static synthetic access$200(Lcom/techno/technoui/themes/common/glowpad/PointCloud$GlowManager;)F
  .registers 2
  .prologue
  .line 66
    iget v0, p0, Lcom/techno/technoui/themes/common/glowpad/PointCloud$GlowManager;->radius:F
    return v0
.end method

.method static synthetic access$300(Lcom/techno/technoui/themes/common/glowpad/PointCloud$GlowManager;)F
  .registers 2
  .prologue
  .line 66
    iget v0, p0, Lcom/techno/technoui/themes/common/glowpad/PointCloud$GlowManager;->alpha:F
    return v0
.end method

.method public getAlpha()F
  .registers 2
  .prologue
  .line 93
    iget v0, p0, Lcom/techno/technoui/themes/common/glowpad/PointCloud$GlowManager;->alpha:F
    return v0
.end method

.method public getRadius()F
  .registers 2
  .prologue
  .line 101
    iget v0, p0, Lcom/techno/technoui/themes/common/glowpad/PointCloud$GlowManager;->radius:F
    return v0
.end method

.method public getX()F
  .registers 2
  .prologue
  .line 77
    iget v0, p0, Lcom/techno/technoui/themes/common/glowpad/PointCloud$GlowManager;->x:F
    return v0
.end method

.method public getY()F
  .registers 2
  .prologue
  .line 85
    iget v0, p0, Lcom/techno/technoui/themes/common/glowpad/PointCloud$GlowManager;->y:F
    return v0
.end method

.method public setAlpha(F)V
  .registers 2
  .prologue
  .line 89
    iput p1, p0, Lcom/techno/technoui/themes/common/glowpad/PointCloud$GlowManager;->alpha:F
  .line 90
    return-void
.end method

.method public setRadius(F)V
  .registers 2
  .prologue
  .line 97
    iput p1, p0, Lcom/techno/technoui/themes/common/glowpad/PointCloud$GlowManager;->radius:F
  .line 98
    return-void
.end method

.method public setX(F)V
  .registers 2
  .prologue
  .line 73
    iput p1, p0, Lcom/techno/technoui/themes/common/glowpad/PointCloud$GlowManager;->x:F
  .line 74
    return-void
.end method

.method public setY(F)V
  .registers 2
  .prologue
  .line 81
    iput p1, p0, Lcom/techno/technoui/themes/common/glowpad/PointCloud$GlowManager;->y:F
  .line 82
    return-void
.end method
