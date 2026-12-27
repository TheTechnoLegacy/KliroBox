.class public final Lcom/techno/technoui/themes/common/recents/RcItem;
.super Ljava/lang/Object;
.source "RcItem.java"


# instance fields
.field public icon:Landroid/graphics/drawable/Drawable;

.field public label:Ljava/lang/CharSequence;

.field public pkg:Ljava/lang/String;

.field public taskId:I

.field public thumb:Landroid/graphics/Bitmap;


# direct methods
.method constructor <init>()V
    .locals 1

    .prologue
    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8
    const/4 v0, -0x1

    iput v0, p0, Lcom/techno/technoui/themes/common/recents/RcItem;->taskId:I

    return-void
.end method
