.class public synthetic Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$3;
.super Ljava/lang/Object;
.source "KeyguardStatusViewManager40.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 4104
  name = null
.end annotation

.field final static synthetic $SwitchMap$com$techno$technoui$lockscreen$IccCard40$State:[I

.method static constructor <clinit>()V
  .catch Ljava/lang/NoSuchFieldError; { :L0 .. :L1 } :L16
  .catch Ljava/lang/NoSuchFieldError; { :L1 .. :L2 } :L15
  .catch Ljava/lang/NoSuchFieldError; { :L2 .. :L3 } :L14
  .catch Ljava/lang/NoSuchFieldError; { :L3 .. :L4 } :L13
  .catch Ljava/lang/NoSuchFieldError; { :L4 .. :L5 } :L12
  .catch Ljava/lang/NoSuchFieldError; { :L5 .. :L6 } :L11
  .catch Ljava/lang/NoSuchFieldError; { :L6 .. :L7 } :L10
  .catch Ljava/lang/NoSuchFieldError; { :L7 .. :L8 } :L9
  .registers 3
  .prologue
  .line 429
    invoke-static { }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;->values()[Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
    move-result-object v0
    array-length v0, v0
    new-array v0, v0, [I
    sput-object v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$3;->$SwitchMap$com$techno$technoui$lockscreen$IccCard40$State:[I
  :L0
    sget-object v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$3;->$SwitchMap$com$techno$technoui$lockscreen$IccCard40$State:[I
    sget-object v1, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;->ABSENT:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;->ordinal()I
    move-result v1
    const/4 v2, 1
    aput v2, v0, v1
  :L1
    sget-object v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$3;->$SwitchMap$com$techno$technoui$lockscreen$IccCard40$State:[I
    sget-object v1, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;->NETWORK_LOCKED:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;->ordinal()I
    move-result v1
    const/4 v2, 2
    aput v2, v0, v1
  :L2
    sget-object v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$3;->$SwitchMap$com$techno$technoui$lockscreen$IccCard40$State:[I
    sget-object v1, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;->NOT_READY:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;->ordinal()I
    move-result v1
    const/4 v2, 3
    aput v2, v0, v1
  :L3
    sget-object v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$3;->$SwitchMap$com$techno$technoui$lockscreen$IccCard40$State:[I
    sget-object v1, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;->PIN_REQUIRED:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;->ordinal()I
    move-result v1
    const/4 v2, 4
    aput v2, v0, v1
  :L4
    sget-object v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$3;->$SwitchMap$com$techno$technoui$lockscreen$IccCard40$State:[I
    sget-object v1, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;->PUK_REQUIRED:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;->ordinal()I
    move-result v1
    const/4 v2, 5
    aput v2, v0, v1
  :L5
    sget-object v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$3;->$SwitchMap$com$techno$technoui$lockscreen$IccCard40$State:[I
    sget-object v1, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;->READY:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;->ordinal()I
    move-result v1
    const/4 v2, 6
    aput v2, v0, v1
  :L6
    sget-object v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$3;->$SwitchMap$com$techno$technoui$lockscreen$IccCard40$State:[I
    sget-object v1, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;->PERM_DISABLED:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;->ordinal()I
    move-result v1
    const/4 v2, 7
    aput v2, v0, v1
  :L7
    sget-object v0, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/KeyguardStatusViewManager40$3;->$SwitchMap$com$techno$technoui$lockscreen$IccCard40$State:[I
    sget-object v1, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;->UNKNOWN:Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;
    invoke-virtual { v1 }, Lcom/techno/technoui/themes/icecreamsandwich/lockscreen/IccCard40$State;->ordinal()I
    move-result v1
    const/16 v2, 8
    aput v2, v0, v1
  :L8
    return-void
  :L9
    move-exception v0
    goto :L8
  :L10
    move-exception v0
    goto :L7
  :L11
    move-exception v0
    goto :L6
  :L12
    move-exception v0
    goto :L5
  :L13
    move-exception v0
    goto :L4
  :L14
    move-exception v0
    goto :L3
  :L15
    move-exception v0
    goto :L2
  :L16
    move-exception v0
    goto :L1
.end method
