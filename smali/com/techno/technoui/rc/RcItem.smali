.class final Lcom/techno/technoui/rc/RcItem;
.super Ljava/lang/Object;
.source "RcItem.java"


# instance fields
.field icon:Landroid/graphics/drawable/Drawable;

.field label:Ljava/lang/CharSequence;

.field pkg:Ljava/lang/String;

.field taskId:I

.field thumb:Landroid/graphics/Bitmap;


# direct methods
.method constructor <init>()V
    .locals 1

    .prologue
    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8
    const/4 v0, -0x1

    iput v0, p0, Lcom/techno/technoui/rc/RcItem;->taskId:I

    return-void
.end method
