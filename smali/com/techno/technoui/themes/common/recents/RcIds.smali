.class public final Lcom/techno/technoui/themes/common/recents/RcIds;
.super Ljava/lang/Object;
.source "RcIds.java"

.method constructor <init>()V
  .registers 1
  .prologue
  .line 9
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method static assign(Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List",
      "<",
      "Lcom/techno/technoui/themes/common/recents/RcItem;",
      ">;)V"
    }
  .end annotation
  .catch Ljava/lang/Throwable; { :L0 .. :L16 } :L5
  .registers 10
  .prologue
    const/4 v1, 0
  :L0
  .line 12
    new-instance v3, Ljava/util/HashMap;
    invoke-direct { v3 }, Ljava/util/HashMap;-><init>()V
  .line 13
    const/4 v0, 3
    new-array v4, v0, [Ljava/lang/String;
    const/4 v0, 0
    const-string v2, "dumpsys activity recents"
    aput-object v2, v4, v0
    const/4 v0, 1
    const-string v2, "dumpsys activity activities"
    aput-object v2, v4, v0
    const/4 v0, 2
    const-string v2, "dumpsys activity"
    aput-object v2, v4, v0
  .line 14
    const-string v0, ""
  .line 15
    array-length v5, v4
    move v2, v1
  :L1
    if-ge v2, v5, :L17
    aget-object v1, v4, v2
  .line 16
    invoke-static { v1 }, Lcom/techno/technoui/themes/common/recents/RcStore;->su(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
  .line 17
    if-nez v1, :L3
  :L2
  .line 15
    add-int/lit8 v1, v2, 1
    move v2, v1
    goto :L1
  :L3
  .line 21
    invoke-static { v1 }, Lcom/techno/technoui/themes/common/recents/RcStore;->parseTasks(Ljava/lang/String;)Ljava/util/ArrayList;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v6
  :L4
    invoke-interface { v6 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L7
    invoke-interface { v6 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Ljava/lang/String;
  .line 22
    const/4 v7, 1
    aget-object v7, v0, v7
    invoke-virtual { v3, v7 }, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z
    move-result v7
    if-nez v7, :L4
  .line 23
    const/4 v7, 1
    aget-object v7, v0, v7
    const/4 v8, 0
    aget-object v0, v0, v8
    invoke-static { v0 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result v0
    invoke-static { v0 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v0
    invoke-virtual { v3, v7, v0 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    goto :L4
  :L5
  .line 51
    move-exception v0
  :L6
  .line 54
    return-void
  :L7
  .line 27
    const-string v0, "(?:taskId=|Task\\{[0-9a-f]+ #)(\\d+)[^\\n]*?(?:cmp=|realActivity=|A=\\d+:|affinity=)([A-Za-z][\\w.]*)"
    invoke-static { v0 }, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;
    move-result-object v0
  .line 28
    invoke-virtual { v0, v1 }, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;
    move-result-object v6
  :L8
  .line 29
    invoke-virtual { v6 }, Ljava/util/regex/Matcher;->find()Z
    move-result v0
    if-eqz v0, :L10
  .line 30
    const/4 v0, 2
    invoke-virtual { v6, v0 }, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;
    move-result-object v0
  .line 31
    const/16 v7, 47
    invoke-virtual { v0, v7 }, Ljava/lang/String;->indexOf(I)I
    move-result v7
  .line 32
    if-lez v7, :L9
  .line 33
    const/4 v8, 0
    invoke-virtual { v0, v8, v7 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v0
  :L9
  .line 35
    invoke-virtual { v3, v0 }, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z
    move-result v7
    if-nez v7, :L8
  .line 36
    const/4 v7, 1
    invoke-virtual { v6, v7 }, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;
    move-result-object v7
    invoke-static { v7 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result v7
    invoke-static { v7 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v7
    invoke-virtual { v3, v0, v7 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    goto :L8
  :L10
  .line 39
    const-string v0, "taskId=(\\d+)"
    invoke-static { v0 }, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;
    move-result-object v0
    invoke-virtual { v0, v1 }, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;
  .line 40
    invoke-virtual { v3 }, Ljava/util/HashMap;->isEmpty()Z
    move-result v0
    if-nez v0, :L18
    move-object v2, v1
  :L11
  .line 44
    invoke-interface { p0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v4
  :L12
    invoke-interface { v4 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L15
    invoke-interface { v4 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/common/recents/RcItem;
  .line 45
    iget-object v1, v0, Lcom/techno/technoui/themes/common/recents/RcItem;->pkg:Ljava/lang/String;
    invoke-virtual { v3, v1 }, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/Integer;
  .line 46
    if-nez v1, :L14
    const/4 v1, -1
  :L13
    iput v1, v0, Lcom/techno/technoui/themes/common/recents/RcItem;->taskId:I
    goto :L12
  :L14
    invoke-virtual { v1 }, Ljava/lang/Integer;->intValue()I
    move-result v1
    goto :L13
  :L15
  .line 48
    invoke-virtual { v3 }, Ljava/util/HashMap;->isEmpty()Z
    move-result v0
    if-eqz v0, :L6
  .line 49
    const/4 v0, 0
    invoke-virtual { v2 }, Ljava/lang/String;->length()I
    move-result v1
    const/16 v3, 300
    invoke-static { v1, v3 }, Ljava/lang/Math;->min(II)I
    move-result v1
    invoke-virtual { v2, v0, v1 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v0
    const/16 v1, 10
    const/16 v2, 124
    invoke-virtual { v0, v1, v2 }, Ljava/lang/String;->replace(CC)Ljava/lang/String;
    move-result-object v0
    sput-object v0, Lcom/techno/technoui/themes/common/recents/RcStore;->lastDump:Ljava/lang/String;
  :L16
    goto/16 :L6
  :L17
    move-object v2, v0
    goto :L11
  :L18
    move-object v0, v1
    goto/16 :L2
.end method
