.class public final enum Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
.super Ljava/lang/Enum;
.source "IccCard40.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 16408
  name = "State"
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Enum",
    "<",
    "Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;",
    ">;"
  }
.end annotation

.field private final static synthetic $VALUES:[Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;

.field public final static enum ABSENT:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;

.field public final static enum NETWORK_LOCKED:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;

.field public final static enum NOT_READY:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;

.field public final static enum PERM_DISABLED:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;

.field public final static enum PIN_REQUIRED:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;

.field public final static enum PUK_REQUIRED:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;

.field public final static enum READY:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;

.field public final static enum UNKNOWN:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;

.method private static synthetic $values()[Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
  .registers 3
  .prologue
  .line 8
    const/16 v0, 8
    new-array v0, v0, [Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
    const/4 v1, 0
    sget-object v2, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;->UNKNOWN:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
    aput-object v2, v0, v1
    const/4 v1, 1
    sget-object v2, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;->ABSENT:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
    aput-object v2, v0, v1
    const/4 v1, 2
    sget-object v2, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;->PIN_REQUIRED:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
    aput-object v2, v0, v1
    const/4 v1, 3
    sget-object v2, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;->PUK_REQUIRED:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
    aput-object v2, v0, v1
    const/4 v1, 4
    sget-object v2, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;->NETWORK_LOCKED:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
    aput-object v2, v0, v1
    const/4 v1, 5
    sget-object v2, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;->READY:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
    aput-object v2, v0, v1
    const/4 v1, 6
    sget-object v2, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;->NOT_READY:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
    aput-object v2, v0, v1
    const/4 v1, 7
    sget-object v2, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;->PERM_DISABLED:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
    aput-object v2, v0, v1
    return-object v0
.end method

.method static constructor <clinit>()V
  .registers 3
  .prologue
  .line 9
    new-instance v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
    const-string v1, "UNKNOWN"
    const/4 v2, 0
    invoke-direct { v0, v1, v2 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;->UNKNOWN:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
    new-instance v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
    const-string v1, "ABSENT"
    const/4 v2, 1
    invoke-direct { v0, v1, v2 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;->ABSENT:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
    new-instance v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
    const-string v1, "PIN_REQUIRED"
    const/4 v2, 2
    invoke-direct { v0, v1, v2 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;->PIN_REQUIRED:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
    new-instance v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
    const-string v1, "PUK_REQUIRED"
    const/4 v2, 3
    invoke-direct { v0, v1, v2 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;->PUK_REQUIRED:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
    new-instance v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
    const-string v1, "NETWORK_LOCKED"
    const/4 v2, 4
    invoke-direct { v0, v1, v2 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;->NETWORK_LOCKED:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
    new-instance v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
    const-string v1, "READY"
    const/4 v2, 5
    invoke-direct { v0, v1, v2 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;->READY:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
    new-instance v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
    const-string v1, "NOT_READY"
    const/4 v2, 6
    invoke-direct { v0, v1, v2 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;->NOT_READY:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
    new-instance v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
    const-string v1, "PERM_DISABLED"
    const/4 v2, 7
    invoke-direct { v0, v1, v2 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;->PERM_DISABLED:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
  .line 8
    invoke-static { }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;->$values()[Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
    move-result-object v0
    sput-object v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;->$VALUES:[Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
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
  .line 8
    invoke-direct { p0, p1, p2 }, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
  .registers 2
  .prologue
  .line 8
    const-class v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
    invoke-static { v0, p0 }, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
    return-object v0
.end method

.method public static values()[Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
  .registers 1
  .prologue
  .line 8
    sget-object v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;->$VALUES:[Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
    invoke-virtual { v0 }, [Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;->clone()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
    return-object v0
.end method
