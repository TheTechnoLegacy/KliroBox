.class public Lcom/techno/technoui/themes/lollipop/L51Theme$6;
.super Ljava/lang/Object;
.implements Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;
.source "L51Theme.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/lollipop/L51Theme;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/techno/technoui/themes/lollipop/L51Theme;

.method constructor <init>(Lcom/techno/technoui/themes/lollipop/L51Theme;)V
  .registers 2
  .prologue
  .line 197
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/L51Theme$6;->this$0:Lcom/techno/technoui/themes/lollipop/L51Theme;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onSharedPreferenceChanged(Landroid/content/SharedPreferences;Ljava/lang/String;)V
  .registers 4
  .prologue
  .line 200
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/L51Theme$6;->this$0:Lcom/techno/technoui/themes/lollipop/L51Theme;
    invoke-virtual { v0, p2 }, Lcom/techno/technoui/themes/lollipop/L51Theme;->prefChanged(Ljava/lang/String;)V
  .line 201
    return-void
.end method
