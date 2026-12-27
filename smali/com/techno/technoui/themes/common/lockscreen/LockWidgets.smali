.class public final Lcom/techno/technoui/themes/common/lockscreen/LockWidgets;
.super Ljava/lang/Object;
.source "LockWidgets.java"

.field final static HOST_ID:I = 19531

.field final static MAX:I = 5

.method constructor <init>()V
  .registers 1
  .prologue
  .line 11
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static host(Landroid/content/Context;)Landroid/appwidget/AppWidgetHost;
  .registers 4
  .prologue
  .line 16
    new-instance v0, Landroid/appwidget/AppWidgetHost;
    invoke-virtual { p0 }, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;
    move-result-object v1
    const/16 v2, 19531
    invoke-direct { v0, v1, v2 }, Landroid/appwidget/AppWidgetHost;-><init>(Landroid/content/Context;I)V
    return-object v0
.end method

.method public static ids(Landroid/content/Context;)Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/content/Context;",
      ")",
      "Ljava/util/List",
      "<",
      "Ljava/lang/Integer;",
      ">;"
    }
  .end annotation
  .catch Ljava/lang/NumberFormatException; { :L1 .. :L2 } :L4
  .registers 7
  .prologue
  .line 20
    new-instance v1, Ljava/util/ArrayList;
    invoke-direct { v1 }, Ljava/util/ArrayList;-><init>()V
  .line 21
    invoke-static { p0 }, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    const-string v2, "lock_widget_ids"
    const-string v3, ""
    invoke-interface { v0, v2, v3 }, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
  .line 22
    const-string v2, ","
    invoke-virtual { v0, v2 }, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;
    move-result-object v2
    array-length v3, v2
    const/4 v0, 0
  :L0
    if-ge v0, v3, :L3
    aget-object v4, v2, v0
  .line 23
    invoke-virtual { v4 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v4
  .line 24
    invoke-virtual { v4 }, Ljava/lang/String;->length()I
    move-result v5
    if-lez v5, :L2
  :L1
  .line 26
    invoke-static { v4 }, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;
    move-result-object v4
    invoke-interface { v1, v4 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  :L2
  .line 22
    add-int/lit8 v0, v0, 1
    goto :L0
  :L3
  .line 32
    return-object v1
  :L4
  .line 27
    move-exception v4
    goto :L2
.end method

.method public static save(Landroid/content/Context;Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/content/Context;",
      "Ljava/util/List",
      "<",
      "Ljava/lang/Integer;",
      ">;)V"
    }
  .end annotation
  .registers 6
  .prologue
  .line 36
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
  .line 37
    invoke-interface { p1 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v2
  :L0
    invoke-interface { v2 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L2
    invoke-interface { v2 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Integer;
  .line 38
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->length()I
    move-result v3
    if-lez v3, :L1
  .line 39
    const/16 v3, 44
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  :L1
  .line 41
    invoke-virtual { v0 }, Ljava/lang/Integer;->intValue()I
    move-result v0
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    goto :L0
  :L2
  .line 43
    invoke-static { p0 }, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    invoke-interface { v0 }, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v0
  .line 44
    const-string v2, "lock_widget_ids"
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-interface { v0, v2, v1 }, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
  .line 45
    invoke-interface { v0 }, Landroid/content/SharedPreferences$Editor;->commit()Z
  .line 46
    return-void
.end method

.method public static setStatusIndex(Landroid/content/Context;I)V
  .registers 4
  .prologue
  .line 54
    invoke-static { p0 }, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    invoke-interface { v0 }, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    const-string v1, "lock_status_index"
    invoke-interface { v0, v1, p1 }, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    invoke-interface { v0 }, Landroid/content/SharedPreferences$Editor;->apply()V
  .line 55
    return-void
.end method

.method public static statusIndex(Landroid/content/Context;)I
  .registers 4
  .prologue
  .line 50
    invoke-static { p0 }, Lcom/techno/technoui/themes/common/prefs/IcsSettings;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    const-string v1, "lock_status_index"
    const/4 v2, -1
    invoke-interface { v0, v1, v2 }, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I
    move-result v0
    return v0
.end method
