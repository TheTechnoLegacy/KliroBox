.class public Lcom/techno/technoui/themes/honeycomb/notification/H32Status$Views;
.super Ljava/lang/Object;
.source "H32Status.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/honeycomb/notification/H32Status;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 8
  name = "Views"
.end annotation

.field batText:Landroid/widget/TextView;

.field public battery:Landroid/widget/ImageView;

.field public bluetooth:Landroid/widget/ImageView;

.field public netText:Landroid/widget/TextView;

.field public signal:Landroid/widget/ImageView;

.field public type:Landroid/widget/ImageView;

.method public constructor <init>()V
  .registers 1
  .prologue
  .line 37
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method
