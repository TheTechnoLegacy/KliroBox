.class public final Lcom/techno/technoui/themes/common/quicksettings/LFix;
.super Ljava/lang/Object;
.source "LFix.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static condense([Landroid/widget/TextView;)V
    .locals 4

    .prologue
    const/4 v0, 0x0

    .line 10
    :try_start_0
    const-string v1, "sans-serif-condensed"

    const/4 v2, 0x0

    invoke-static {v1, v2}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v1

    .line 11
    array-length v2, p0

    :goto_0
    if-ge v0, v2, :cond_1

    aget-object v3, p0, v0

    .line 12
    if-eqz v3, :cond_0

    .line 13
    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 11
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 16
    :catch_0
    move-exception v0

    .line 18
    :cond_1
    return-void
.end method
