.class public final enum Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$DisplayMode;
.super Ljava/lang/Enum;
.source "LockPatternView40.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 16409
  name = "DisplayMode"
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Enum",
    "<",
    "Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$DisplayMode;",
    ">;"
  }
.end annotation

.field private final static synthetic $VALUES:[Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$DisplayMode;

.field public final static enum Animate:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$DisplayMode;

.field public final static enum Correct:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$DisplayMode;

.field public final static enum Wrong:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$DisplayMode;

.method private static synthetic $values()[Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$DisplayMode;
  .registers 3
  .prologue
  .line 191
    const/4 v0, 3
    new-array v0, v0, [Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$DisplayMode;
    const/4 v1, 0
    sget-object v2, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$DisplayMode;->Correct:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$DisplayMode;
    aput-object v2, v0, v1
    const/4 v1, 1
    sget-object v2, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$DisplayMode;->Animate:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$DisplayMode;
    aput-object v2, v0, v1
    const/4 v1, 2
    sget-object v2, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$DisplayMode;->Wrong:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$DisplayMode;
    aput-object v2, v0, v1
    return-object v0
.end method

.method static constructor <clinit>()V
  .registers 3
  .prologue
  .line 196
    new-instance v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$DisplayMode;
    const-string v1, "Correct"
    const/4 v2, 0
    invoke-direct { v0, v1, v2 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$DisplayMode;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$DisplayMode;->Correct:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$DisplayMode;
  .line 201
    new-instance v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$DisplayMode;
    const-string v1, "Animate"
    const/4 v2, 1
    invoke-direct { v0, v1, v2 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$DisplayMode;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$DisplayMode;->Animate:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$DisplayMode;
  .line 206
    new-instance v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$DisplayMode;
    const-string v1, "Wrong"
    const/4 v2, 2
    invoke-direct { v0, v1, v2 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$DisplayMode;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$DisplayMode;->Wrong:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$DisplayMode;
  .line 191
    invoke-static { }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$DisplayMode;->$values()[Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$DisplayMode;
    move-result-object v0
    sput-object v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$DisplayMode;->$VALUES:[Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$DisplayMode;
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 191
    invoke-direct { p0, p1, p2 }, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$DisplayMode;
  .registers 2
  .prologue
  .line 191
    const-class v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$DisplayMode;
    invoke-static { v0, p0 }, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$DisplayMode;
    return-object v0
.end method

.method public static values()[Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$DisplayMode;
  .registers 1
  .prologue
  .line 191
    sget-object v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$DisplayMode;->$VALUES:[Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$DisplayMode;
    invoke-virtual { v0 }, [Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$DisplayMode;->clone()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/LockPatternView40$DisplayMode;
    return-object v0
.end method
