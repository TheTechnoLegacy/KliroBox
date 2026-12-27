.class public final enum Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$StatusMode;
.super Ljava/lang/Enum;
.source "KeyguardStatusViewManager40.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 16408
  name = "StatusMode"
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Enum",
    "<",
    "Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$StatusMode;",
    ">;"
  }
.end annotation

.field private final static synthetic $VALUES:[Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$StatusMode;

.field public final static enum NetworkLocked:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$StatusMode;

.field public final static enum Normal:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$StatusMode;

.field public final static enum SimLocked:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$StatusMode;

.field public final static enum SimMissing:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$StatusMode;

.field public final static enum SimMissingLocked:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$StatusMode;

.field public final static enum SimPermDisabled:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$StatusMode;

.field public final static enum SimPukLocked:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$StatusMode;

.field private final mShowStatusLines:Z

.method private static synthetic $values()[Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$StatusMode;
  .registers 3
  .prologue
  .line 555
    const/4 v0, 7
    new-array v0, v0, [Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$StatusMode;
    const/4 v1, 0
    sget-object v2, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$StatusMode;->Normal:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$StatusMode;
    aput-object v2, v0, v1
    const/4 v1, 1
    sget-object v2, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$StatusMode;->NetworkLocked:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$StatusMode;
    aput-object v2, v0, v1
    const/4 v1, 2
    sget-object v2, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$StatusMode;->SimMissing:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$StatusMode;
    aput-object v2, v0, v1
    const/4 v1, 3
    sget-object v2, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$StatusMode;->SimMissingLocked:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$StatusMode;
    aput-object v2, v0, v1
    const/4 v1, 4
    sget-object v2, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$StatusMode;->SimPukLocked:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$StatusMode;
    aput-object v2, v0, v1
    const/4 v1, 5
    sget-object v2, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$StatusMode;->SimLocked:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$StatusMode;
    aput-object v2, v0, v1
    const/4 v1, 6
    sget-object v2, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$StatusMode;->SimPermDisabled:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$StatusMode;
    aput-object v2, v0, v1
    return-object v0
.end method

.method static constructor <clinit>()V
  .registers 5
  .prologue
    const/4 v4, 1
    const/4 v3, 0
  .line 559
    new-instance v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$StatusMode;
    const-string v1, "Normal"
    invoke-direct { v0, v1, v3, v4 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$StatusMode;-><init>(Ljava/lang/String;IZ)V
    sput-object v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$StatusMode;->Normal:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$StatusMode;
  .line 564
    new-instance v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$StatusMode;
    const-string v1, "NetworkLocked"
    invoke-direct { v0, v1, v4, v4 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$StatusMode;-><init>(Ljava/lang/String;IZ)V
    sput-object v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$StatusMode;->NetworkLocked:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$StatusMode;
  .line 569
    new-instance v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$StatusMode;
    const-string v1, "SimMissing"
    const/4 v2, 2
    invoke-direct { v0, v1, v2, v3 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$StatusMode;-><init>(Ljava/lang/String;IZ)V
    sput-object v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$StatusMode;->SimMissing:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$StatusMode;
  .line 575
    new-instance v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$StatusMode;
    const-string v1, "SimMissingLocked"
    const/4 v2, 3
    invoke-direct { v0, v1, v2, v3 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$StatusMode;-><init>(Ljava/lang/String;IZ)V
    sput-object v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$StatusMode;->SimMissingLocked:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$StatusMode;
  .line 581
    new-instance v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$StatusMode;
    const-string v1, "SimPukLocked"
    const/4 v2, 4
    invoke-direct { v0, v1, v2, v3 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$StatusMode;-><init>(Ljava/lang/String;IZ)V
    sput-object v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$StatusMode;->SimPukLocked:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$StatusMode;
  .line 586
    new-instance v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$StatusMode;
    const-string v1, "SimLocked"
    const/4 v2, 5
    invoke-direct { v0, v1, v2, v4 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$StatusMode;-><init>(Ljava/lang/String;IZ)V
    sput-object v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$StatusMode;->SimLocked:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$StatusMode;
  .line 591
    new-instance v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$StatusMode;
    const-string v1, "SimPermDisabled"
    const/4 v2, 6
    invoke-direct { v0, v1, v2, v3 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$StatusMode;-><init>(Ljava/lang/String;IZ)V
    sput-object v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$StatusMode;->SimPermDisabled:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$StatusMode;
  .line 555
    invoke-static { }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$StatusMode;->$values()[Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$StatusMode;
    move-result-object v0
    sput-object v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$StatusMode;->$VALUES:[Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$StatusMode;
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;IZ)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(Z)V"
    }
  .end annotation
  .registers 4
  .prologue
  .line 595
    invoke-direct { p0, p1, p2 }, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V
  .line 596
    iput-boolean p3, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$StatusMode;->mShowStatusLines:Z
  .line 597
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$StatusMode;
  .registers 2
  .prologue
  .line 555
    const-class v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$StatusMode;
    invoke-static { v0, p0 }, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$StatusMode;
    return-object v0
.end method

.method public static values()[Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$StatusMode;
  .registers 1
  .prologue
  .line 555
    sget-object v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$StatusMode;->$VALUES:[Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$StatusMode;
    invoke-virtual { v0 }, [Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$StatusMode;->clone()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$StatusMode;
    return-object v0
.end method

.method public shouldShowStatusLines()Z
  .registers 2
  .prologue
  .line 604
    iget-boolean v0, p0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$StatusMode;->mShowStatusLines:Z
    return v0
.end method
