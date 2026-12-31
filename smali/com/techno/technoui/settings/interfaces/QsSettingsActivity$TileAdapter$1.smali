.class public Lcom/techno/technoui/settings/interfaces/QsSettingsActivity$TileAdapter$1;
.super Ljava/lang/Object;
.implements Ljava/util/Comparator;
.source "QsSettingsActivity.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/settings/interfaces/QsSettingsActivity$TileAdapter;-><init>(Landroid/content/Context;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Object;",
    "Ljava/util/Comparator",
    "<",
    "Ljava/lang/Integer;",
    ">;"
  }
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/settings/interfaces/QsSettingsActivity$TileAdapter;

.field final synthetic val$collator:Ljava/text/Collator;

.method constructor <init>(Lcom/techno/technoui/settings/interfaces/QsSettingsActivity$TileAdapter;Ljava/text/Collator;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .prologue
  .line 293
    iput-object p1, p0, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity$TileAdapter$1;->this$0:Lcom/techno/technoui/settings/interfaces/QsSettingsActivity$TileAdapter;
    iput-object p2, p0, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity$TileAdapter$1;->val$collator:Ljava/text/Collator;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public compare(Ljava/lang/Integer;Ljava/lang/Integer;)I
  .registers 7
  .prologue
  .line 295
    iget-object v0, p0, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity$TileAdapter$1;->val$collator:Ljava/text/Collator;
    sget-object v1, Lcom/techno/technoui/themes/common/quicksettings/QsCfg;->NAMES:[Ljava/lang/String;
    invoke-virtual { p1 }, Ljava/lang/Integer;->intValue()I
    move-result v2
    aget-object v1, v1, v2
    sget-object v2, Lcom/techno/technoui/themes/common/quicksettings/QsCfg;->NAMES:[Ljava/lang/String;
    invoke-virtual { p2 }, Ljava/lang/Integer;->intValue()I
    move-result v3
    aget-object v2, v2, v3
    invoke-virtual { v0, v1, v2 }, Ljava/text/Collator;->compare(Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    return v0
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
  .registers 4
  .prologue
  .line 293
    check-cast p1, Ljava/lang/Integer;
    check-cast p2, Ljava/lang/Integer;
    invoke-virtual { p0, p1, p2 }, Lcom/techno/technoui/settings/interfaces/QsSettingsActivity$TileAdapter$1;->compare(Ljava/lang/Integer;Ljava/lang/Integer;)I
    move-result v0
    return v0
.end method
