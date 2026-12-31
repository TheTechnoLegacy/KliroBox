.class public final Lcom/techno/technoui/themes/common/notification/NotifStyle$Pick;
.super Ljava/lang/Object;
.source "NotifStyle.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/techno/technoui/themes/common/notification/NotifStyle;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Pick"
.end annotation


# instance fields
.field final base:Landroid/content/Context;

.field final importance:I

.field final index:I

.field final opts:[Lcom/techno/technoui/themes/common/notification/NotifStyle$OptionView;

.field final sbn:Landroid/service/notification/StatusBarNotification;


# direct methods
.method constructor <init>(Landroid/content/Context;Landroid/service/notification/StatusBarNotification;I[Lcom/techno/technoui/themes/common/notification/NotifStyle$OptionView;I)V
    .locals 0

    .prologue
    .line 306
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 307
    iput-object p1, p0, Lcom/techno/technoui/themes/common/notification/NotifStyle$Pick;->base:Landroid/content/Context;

    .line 308
    iput-object p2, p0, Lcom/techno/technoui/themes/common/notification/NotifStyle$Pick;->sbn:Landroid/service/notification/StatusBarNotification;

    .line 309
    iput p3, p0, Lcom/techno/technoui/themes/common/notification/NotifStyle$Pick;->importance:I

    .line 310
    iput-object p4, p0, Lcom/techno/technoui/themes/common/notification/NotifStyle$Pick;->opts:[Lcom/techno/technoui/themes/common/notification/NotifStyle$OptionView;

    .line 311
    iput p5, p0, Lcom/techno/technoui/themes/common/notification/NotifStyle$Pick;->index:I

    .line 312
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 5

    .prologue
    const/4 v2, 0x0

    const/4 v1, 0x1

    .line 316
    iget-object v0, p0, Lcom/techno/technoui/themes/common/notification/NotifStyle$Pick;->base:Landroid/content/Context;

    iget-object v3, p0, Lcom/techno/technoui/themes/common/notification/NotifStyle$Pick;->sbn:Landroid/service/notification/StatusBarNotification;

    iget v4, p0, Lcom/techno/technoui/themes/common/notification/NotifStyle$Pick;->importance:I

    invoke-static {v0, v3, v4}, Lcom/techno/technoui/themes/common/notification/NotifStyle;->setImportance(Landroid/content/Context;Landroid/service/notification/StatusBarNotification;I)V

    .line 317
    iget-object v0, p0, Lcom/techno/technoui/themes/common/notification/NotifStyle$Pick;->opts:[Lcom/techno/technoui/themes/common/notification/NotifStyle$OptionView;

    aget-object v3, v0, v2

    iget v0, p0, Lcom/techno/technoui/themes/common/notification/NotifStyle$Pick;->index:I

    if-nez v0, :cond_0

    move v0, v1

    :goto_0
    invoke-virtual {v3, v0}, Lcom/techno/technoui/themes/common/notification/NotifStyle$OptionView;->select(Z)V

    .line 318
    iget-object v0, p0, Lcom/techno/technoui/themes/common/notification/NotifStyle$Pick;->opts:[Lcom/techno/technoui/themes/common/notification/NotifStyle$OptionView;

    aget-object v0, v0, v1

    iget v3, p0, Lcom/techno/technoui/themes/common/notification/NotifStyle$Pick;->index:I

    if-ne v3, v1, :cond_1

    :goto_1
    invoke-virtual {v0, v1}, Lcom/techno/technoui/themes/common/notification/NotifStyle$OptionView;->select(Z)V

    .line 319
    return-void

    :cond_0
    move v0, v2

    .line 317
    goto :goto_0

    :cond_1
    move v1, v2

    .line 318
    goto :goto_1
.end method
