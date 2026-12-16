.class Lcom/techno/technoui/kg43/Ease$Quart;
.super Ljava/lang/Object;
.source "Ease.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/kg43/Ease;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 8
  name = "Quart"
.end annotation

.field public final static easeIn:Landroid/animation/TimeInterpolator;

.field public final static easeInOut:Landroid/animation/TimeInterpolator;

.field public final static easeOut:Landroid/animation/TimeInterpolator;

.method static constructor <clinit>()V
  .registers 1
  .prologue
  .line 75
    new-instance v0, Lcom/techno/technoui/kg43/Ease$Quart$1;
    invoke-direct { v0 }, Lcom/techno/technoui/kg43/Ease$Quart$1;-><init>()V
    sput-object v0, Lcom/techno/technoui/kg43/Ease$Quart;->easeIn:Landroid/animation/TimeInterpolator;
  .line 80
    new-instance v0, Lcom/techno/technoui/kg43/Ease$Quart$2;
    invoke-direct { v0 }, Lcom/techno/technoui/kg43/Ease$Quart$2;-><init>()V
    sput-object v0, Lcom/techno/technoui/kg43/Ease$Quart;->easeOut:Landroid/animation/TimeInterpolator;
  .line 85
    new-instance v0, Lcom/techno/technoui/kg43/Ease$Quart$3;
    invoke-direct { v0 }, Lcom/techno/technoui/kg43/Ease$Quart$3;-><init>()V
    sput-object v0, Lcom/techno/technoui/kg43/Ease$Quart;->easeInOut:Landroid/animation/TimeInterpolator;
    return-void
.end method

.method constructor <init>()V
  .registers 1
  .prologue
  .line 74
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method
