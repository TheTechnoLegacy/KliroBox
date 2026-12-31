.class public final enum Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$UserBoolean;
.super Ljava/lang/Enum;
.source "QSTile.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 16412
  name = "UserBoolean"
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Enum",
    "<",
    "Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$UserBoolean;",
    ">;"
  }
.end annotation

.field private final static synthetic $VALUES:[Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$UserBoolean;

.field public final static enum BACKGROUND_FALSE:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$UserBoolean;

.field public final static enum BACKGROUND_TRUE:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$UserBoolean;

.field public final static enum USER_FALSE:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$UserBoolean;

.field public final static enum USER_TRUE:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$UserBoolean;

.field public final userInitiated:Z

.field public final value:Z

.method private static synthetic $values()[Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$UserBoolean;
  .registers 3
  .prologue
  .line 366
    const/4 v0, 4
    new-array v0, v0, [Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$UserBoolean;
    const/4 v1, 0
    sget-object v2, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$UserBoolean;->USER_TRUE:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$UserBoolean;
    aput-object v2, v0, v1
    const/4 v1, 1
    sget-object v2, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$UserBoolean;->USER_FALSE:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$UserBoolean;
    aput-object v2, v0, v1
    const/4 v1, 2
    sget-object v2, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$UserBoolean;->BACKGROUND_TRUE:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$UserBoolean;
    aput-object v2, v0, v1
    const/4 v1, 3
    sget-object v2, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$UserBoolean;->BACKGROUND_FALSE:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$UserBoolean;
    aput-object v2, v0, v1
    return-object v0
.end method

.method static constructor <clinit>()V
  .registers 5
  .prologue
    const/4 v4, 1
    const/4 v3, 0
  .line 367
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$UserBoolean;
    const-string v1, "USER_TRUE"
    invoke-direct { v0, v1, v3, v4, v4 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$UserBoolean;-><init>(Ljava/lang/String;IZZ)V
    sput-object v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$UserBoolean;->USER_TRUE:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$UserBoolean;
  .line 368
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$UserBoolean;
    const-string v1, "USER_FALSE"
    invoke-direct { v0, v1, v4, v4, v3 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$UserBoolean;-><init>(Ljava/lang/String;IZZ)V
    sput-object v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$UserBoolean;->USER_FALSE:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$UserBoolean;
  .line 369
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$UserBoolean;
    const-string v1, "BACKGROUND_TRUE"
    const/4 v2, 2
    invoke-direct { v0, v1, v2, v3, v4 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$UserBoolean;-><init>(Ljava/lang/String;IZZ)V
    sput-object v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$UserBoolean;->BACKGROUND_TRUE:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$UserBoolean;
  .line 370
    new-instance v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$UserBoolean;
    const-string v1, "BACKGROUND_FALSE"
    const/4 v2, 3
    invoke-direct { v0, v1, v2, v3, v3 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$UserBoolean;-><init>(Ljava/lang/String;IZZ)V
    sput-object v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$UserBoolean;->BACKGROUND_FALSE:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$UserBoolean;
  .line 366
    invoke-static { }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$UserBoolean;->$values()[Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$UserBoolean;
    move-result-object v0
    sput-object v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$UserBoolean;->$VALUES:[Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$UserBoolean;
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;IZZ)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(ZZ)V"
    }
  .end annotation
  .registers 5
  .prologue
  .line 373
    invoke-direct { p0, p1, p2 }, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V
  .line 374
    iput-boolean p4, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$UserBoolean;->value:Z
  .line 375
    iput-boolean p3, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$UserBoolean;->userInitiated:Z
  .line 376
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$UserBoolean;
  .registers 2
  .prologue
  .line 366
    const-class v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$UserBoolean;
    invoke-static { v0, p0 }, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$UserBoolean;
    return-object v0
.end method

.method public static values()[Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$UserBoolean;
  .registers 1
  .prologue
  .line 366
    sget-object v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$UserBoolean;->$VALUES:[Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$UserBoolean;
    invoke-virtual { v0 }, [Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$UserBoolean;->clone()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$UserBoolean;
    return-object v0
.end method
