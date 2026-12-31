.class public Lcom/techno/technoui/themes/common/glowpad/Tweener;
.super Ljava/lang/Object;
.source "Tweener.java"

.field private final static DEBUG:Z = false

.field private final static TAG:Ljava/lang/String; = "Tweener"

.field private static mCleanupListener:Landroid/animation/Animator$AnimatorListener;

.field private static sTweens:Ljava/util/HashMap;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/HashMap",
      "<",
      "Ljava/lang/Object;",
      "Lcom/techno/technoui/themes/common/glowpad/Tweener;",
      ">;"
    }
  .end annotation
.end field

.field public animator:Landroid/animation/ObjectAnimator;

.method static constructor <clinit>()V
  .registers 1
  .prologue
  .line 38
    new-instance v0, Ljava/util/HashMap;
    invoke-direct { v0 }, Ljava/util/HashMap;-><init>()V
    sput-object v0, Lcom/techno/technoui/themes/common/glowpad/Tweener;->sTweens:Ljava/util/HashMap;
  .line 140
    new-instance v0, Lcom/techno/technoui/themes/common/glowpad/Tweener$1;
    invoke-direct { v0 }, Lcom/techno/technoui/themes/common/glowpad/Tweener$1;-><init>()V
    sput-object v0, Lcom/techno/technoui/themes/common/glowpad/Tweener;->mCleanupListener:Landroid/animation/Animator$AnimatorListener;
    return-void
.end method

.method public constructor <init>(Landroid/animation/ObjectAnimator;)V
  .registers 2
  .prologue
  .line 40
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 41
    iput-object p1, p0, Lcom/techno/technoui/themes/common/glowpad/Tweener;->animator:Landroid/animation/ObjectAnimator;
  .line 42
    return-void
.end method

.method static synthetic access$000(Landroid/animation/Animator;)V
  .registers 1
  .prologue
  .line 33
    invoke-static { p0 }, Lcom/techno/technoui/themes/common/glowpad/Tweener;->remove(Landroid/animation/Animator;)V
    return-void
.end method

.method private static remove(Landroid/animation/Animator;)V
  .registers 3
  .prologue
  .line 45
    sget-object v0, Lcom/techno/technoui/themes/common/glowpad/Tweener;->sTweens:Ljava/util/HashMap;
    invoke-virtual { v0 }, Ljava/util/HashMap;->entrySet()Ljava/util/Set;
    move-result-object v0
    invoke-interface { v0 }, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L0
  .line 46
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L1
  .line 47
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/util/Map$Entry;
  .line 48
    invoke-interface { v0 }, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/common/glowpad/Tweener;
    iget-object v0, v0, Lcom/techno/technoui/themes/common/glowpad/Tweener;->animator:Landroid/animation/ObjectAnimator;
    if-ne v0, p0, :L0
  .line 51
    invoke-interface { v1 }, Ljava/util/Iterator;->remove()V
  :L1
  .line 55
    return-void
.end method

.method private static varargs replace(Ljava/util/ArrayList;[Ljava/lang/Object;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/ArrayList",
      "<",
      "Landroid/animation/PropertyValuesHolder;",
      ">;[",
      "Ljava/lang/Object;",
      ")V"
    }
  .end annotation
  .registers 6
  .prologue
  .line 164
    array-length v2, p1
    const/4 v0, 0
    move v1, v0
  :L0
    if-ge v1, v2, :L3
    aget-object v0, p1, v1
  .line 165
    sget-object v3, Lcom/techno/technoui/themes/common/glowpad/Tweener;->sTweens:Ljava/util/HashMap;
    invoke-virtual { v3, v0 }, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/common/glowpad/Tweener;
  .line 166
    if-eqz v0, :L1
  .line 167
    iget-object v3, v0, Lcom/techno/technoui/themes/common/glowpad/Tweener;->animator:Landroid/animation/ObjectAnimator;
    invoke-virtual { v3 }, Landroid/animation/ObjectAnimator;->cancel()V
  .line 168
    if-eqz p0, :L2
  .line 169
    iget-object v3, v0, Lcom/techno/technoui/themes/common/glowpad/Tweener;->animator:Landroid/animation/ObjectAnimator;
  .line 170
    invoke-virtual { p0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    new-array v0, v0, [Landroid/animation/PropertyValuesHolder;
    invoke-virtual { p0, v0 }, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Landroid/animation/PropertyValuesHolder;
  .line 169
    invoke-virtual { v3, v0 }, Landroid/animation/ObjectAnimator;->setValues([Landroid/animation/PropertyValuesHolder;)V
  :L1
  .line 164
    add-int/lit8 v0, v1, 1
    move v1, v0
    goto :L0
  :L2
  .line 172
    sget-object v3, Lcom/techno/technoui/themes/common/glowpad/Tweener;->sTweens:Ljava/util/HashMap;
    invoke-virtual { v3, v0 }, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;
    goto :L1
  :L3
  .line 176
    return-void
.end method

.method public static reset()V
  .registers 1
  .prologue
  .line 160
    sget-object v0, Lcom/techno/technoui/themes/common/glowpad/Tweener;->sTweens:Ljava/util/HashMap;
    invoke-virtual { v0 }, Ljava/util/HashMap;->clear()V
  .line 161
    return-void
.end method

.method public static varargs to(Ljava/lang/Object;J[Ljava/lang/Object;)Lcom/techno/technoui/themes/common/glowpad/Tweener;
  .registers 19
  .prologue
  .line 58
    const-wide/16 v8, 0
  .line 59
    const/4 v7, 0
  .line 60
    const/4 v6, 0
  .line 61
    const/4 v5, 0
  .line 64
    new-instance v11, Ljava/util/ArrayList;
    move-object/from16 v0, p3
    array-length v2, v0
    div-int/lit8 v2, v2, 2
    invoke-direct { v11, v2 }, Ljava/util/ArrayList;-><init>(I)V
  .line 65
    const/4 v2, 0
    move v10, v2
  :L0
    move-object/from16 v0, p3
    array-length v2, v0
    if-ge v10, v2, :L14
  .line 66
    aget-object v2, p3, v10
    instance-of v2, v2, Ljava/lang/String;
    if-nez v2, :L1
  .line 67
    new-instance v2, Ljava/lang/IllegalArgumentException;
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v4, "Key must be a string: "
    invoke-virtual { v3, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    aget-object v4, p3, v10
    invoke-virtual { v3, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual { v3 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v3
    invoke-direct { v2, v3 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v2
  :L1
  .line 69
    aget-object v2, p3, v10
    check-cast v2, Ljava/lang/String;
  .line 70
    add-int/lit8 v3, v10, 1
    aget-object v3, p3, v3
  .line 71
    const-string v4, "simultaneousTween"
    invoke-virtual { v4, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v4
    if-eqz v4, :L3
    move-object v2, v5
    move-object v4, v6
  :L2
  .line 65
    add-int/lit8 v3, v10, 2
    move v10, v3
    move-object v5, v2
    move-object v6, v4
    goto :L0
  :L3
  .line 73
    const-string v4, "ease"
    invoke-virtual { v4, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v4
    if-eqz v4, :L4
    move-object v2, v3
  .line 74
    check-cast v2, Landroid/animation/TimeInterpolator;
    move-object v4, v6
    goto :L2
  :L4
  .line 75
    const-string v4, "onUpdate"
    invoke-virtual { v4, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v4
    if-nez v4, :L5
    const-string v4, "onUpdateListener"
    invoke-virtual { v4, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v4
    if-eqz v4, :L6
  :L5
  .line 76
    check-cast v3, Landroid/animation/ValueAnimator$AnimatorUpdateListener;
    move-object v2, v5
    move-object v4, v6
    move-object v7, v3
    goto :L2
  :L6
  .line 77
    const-string v4, "onComplete"
    invoke-virtual { v4, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v4
    if-nez v4, :L7
    const-string v4, "onCompleteListener"
    invoke-virtual { v4, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v4
    if-eqz v4, :L8
  :L7
  .line 78
    check-cast v3, Landroid/animation/Animator$AnimatorListener;
    move-object v2, v5
    move-object v4, v3
    goto :L2
  :L8
  .line 79
    const-string v4, "delay"
    invoke-virtual { v4, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v4
    if-eqz v4, :L9
  .line 80
    check-cast v3, Ljava/lang/Number;
    invoke-virtual { v3 }, Ljava/lang/Number;->longValue()J
    move-result-wide v8
    move-object v2, v5
    move-object v4, v6
    goto :L2
  :L9
  .line 81
    const-string v4, "syncWith"
    invoke-virtual { v4, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v4
    if-eqz v4, :L10
    move-object v2, v5
    move-object v4, v6
    goto :L2
  :L10
  .line 83
    instance-of v4, v3, [F
    if-eqz v4, :L11
  .line 84
    const/4 v4, 2
    new-array v12, v4, [F
    const/4 v13, 0
    move-object v4, v3
    check-cast v4, [F
    const/4 v14, 0
    aget v4, v4, v14
    aput v4, v12, v13
    const/4 v4, 1
    check-cast v3, [F
    const/4 v13, 1
    aget v3, v3, v13
    aput v3, v12, v4
    invoke-static { v2, v12 }, Landroid/animation/PropertyValuesHolder;->ofFloat(Ljava/lang/String;[F)Landroid/animation/PropertyValuesHolder;
    move-result-object v2
    invoke-virtual { v11, v2 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    move-object v2, v5
    move-object v4, v6
    goto :L2
  :L11
  .line 86
    instance-of v4, v3, [I
    if-eqz v4, :L12
  .line 87
    const/4 v4, 2
    new-array v12, v4, [I
    const/4 v13, 0
    move-object v4, v3
    check-cast v4, [I
    const/4 v14, 0
    aget v4, v4, v14
    aput v4, v12, v13
    const/4 v4, 1
    check-cast v3, [I
    const/4 v13, 1
    aget v3, v3, v13
    aput v3, v12, v4
    invoke-static { v2, v12 }, Landroid/animation/PropertyValuesHolder;->ofInt(Ljava/lang/String;[I)Landroid/animation/PropertyValuesHolder;
    move-result-object v2
    invoke-virtual { v11, v2 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    move-object v2, v5
    move-object v4, v6
    goto/16 :L2
  :L12
  .line 89
    instance-of v4, v3, Ljava/lang/Number;
    if-eqz v4, :L13
  .line 90
    check-cast v3, Ljava/lang/Number;
    invoke-virtual { v3 }, Ljava/lang/Number;->floatValue()F
    move-result v3
  .line 91
    const/4 v4, 1
    new-array v4, v4, [F
    const/4 v12, 0
    aput v3, v4, v12
    invoke-static { v2, v4 }, Landroid/animation/PropertyValuesHolder;->ofFloat(Ljava/lang/String;[F)Landroid/animation/PropertyValuesHolder;
    move-result-object v2
    invoke-virtual { v11, v2 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    move-object v2, v5
    move-object v4, v6
  .line 92
    goto/16 :L2
  :L13
  .line 93
    new-instance v4, Ljava/lang/IllegalArgumentException;
    new-instance v5, Ljava/lang/StringBuilder;
    invoke-direct { v5 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v6, "Bad argument for key \""
    invoke-virtual { v5, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    invoke-virtual { v5, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v5, "\" with value "
    invoke-virtual { v2, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
  .line 94
    invoke-virtual { v3 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v3
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-direct { v4, v2 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v4
  :L14
  .line 99
    sget-object v2, Lcom/techno/technoui/themes/common/glowpad/Tweener;->sTweens:Ljava/util/HashMap;
    invoke-virtual { v2, p0 }, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lcom/techno/technoui/themes/common/glowpad/Tweener;
  .line 101
    if-nez v2, :L19
  .line 103
    invoke-virtual { v11 }, Ljava/util/ArrayList;->size()I
    move-result v2
    new-array v2, v2, [Landroid/animation/PropertyValuesHolder;
    invoke-virtual { v11, v2 }, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;
    move-result-object v2
    check-cast v2, [Landroid/animation/PropertyValuesHolder;
  .line 102
    invoke-static { p0, v2 }, Landroid/animation/ObjectAnimator;->ofPropertyValuesHolder(Ljava/lang/Object;[Landroid/animation/PropertyValuesHolder;)Landroid/animation/ObjectAnimator;
    move-result-object v2
  .line 104
    new-instance v4, Lcom/techno/technoui/themes/common/glowpad/Tweener;
    invoke-direct { v4, v2 }, Lcom/techno/technoui/themes/common/glowpad/Tweener;-><init>(Landroid/animation/ObjectAnimator;)V
  .line 105
    sget-object v3, Lcom/techno/technoui/themes/common/glowpad/Tweener;->sTweens:Ljava/util/HashMap;
    invoke-virtual { v3, p0, v4 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    move-object v3, v2
  :L15
  .line 112
    if-eqz v5, :L16
  .line 113
    invoke-virtual { v3, v5 }, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V
  :L16
  .line 117
    invoke-virtual { v3, v8, v9 }, Landroid/animation/ObjectAnimator;->setStartDelay(J)V
  .line 118
    move-wide/from16 v0, p1
    invoke-virtual { v3, v0, v1 }, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;
  .line 119
    if-eqz v7, :L17
  .line 120
    invoke-virtual { v3 }, Landroid/animation/ObjectAnimator;->removeAllUpdateListeners()V
  .line 121
    invoke-virtual { v3, v7 }, Landroid/animation/ObjectAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
  :L17
  .line 123
    if-eqz v6, :L18
  .line 124
    invoke-virtual { v3 }, Landroid/animation/ObjectAnimator;->removeAllListeners()V
  .line 125
    invoke-virtual { v3, v6 }, Landroid/animation/ObjectAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V
  :L18
  .line 127
    sget-object v2, Lcom/techno/technoui/themes/common/glowpad/Tweener;->mCleanupListener:Landroid/animation/Animator$AnimatorListener;
    invoke-virtual { v3, v2 }, Landroid/animation/ObjectAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V
  .line 129
    return-object v4
  :L19
  .line 108
    sget-object v3, Lcom/techno/technoui/themes/common/glowpad/Tweener;->sTweens:Ljava/util/HashMap;
    invoke-virtual { v3, p0 }, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Lcom/techno/technoui/themes/common/glowpad/Tweener;
    iget-object v3, v3, Lcom/techno/technoui/themes/common/glowpad/Tweener;->animator:Landroid/animation/ObjectAnimator;
  .line 109
    const/4 v4, 1
    new-array v4, v4, [Ljava/lang/Object;
    const/4 v10, 0
    aput-object p0, v4, v10
    invoke-static { v11, v4 }, Lcom/techno/technoui/themes/common/glowpad/Tweener;->replace(Ljava/util/ArrayList;[Ljava/lang/Object;)V
    move-object v4, v2
    goto :L15
.end method

.method varargs from(Ljava/lang/Object;J[Ljava/lang/Object;)Lcom/techno/technoui/themes/common/glowpad/Tweener;
  .registers 7
  .prologue
  .line 136
    invoke-static { p1, p2, p3, p4 }, Lcom/techno/technoui/themes/common/glowpad/Tweener;->to(Ljava/lang/Object;J[Ljava/lang/Object;)Lcom/techno/technoui/themes/common/glowpad/Tweener;
    move-result-object v0
    return-object v0
.end method
