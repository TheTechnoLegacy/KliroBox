.class public Lcom/techno/technoui/themes/jellybean/statusbar/JbTicker$1;
.super Ljava/lang/Object;
.source "JbTicker.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/techno/technoui/themes/jellybean/statusbar/JbTicker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/techno/technoui/themes/jellybean/statusbar/JbTicker;


# direct methods
.method constructor <init>(Lcom/techno/technoui/themes/jellybean/statusbar/JbTicker;)V
    .locals 0

    .prologue
    .line 240
    iput-object p1, p0, Lcom/techno/technoui/themes/jellybean/statusbar/JbTicker$1;->this$0:Lcom/techno/technoui/themes/jellybean/statusbar/JbTicker;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 242
    :goto_0
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/statusbar/JbTicker$1;->this$0:Lcom/techno/technoui/themes/jellybean/statusbar/JbTicker;

    invoke-static {v0}, Lcom/techno/technoui/themes/jellybean/statusbar/JbTicker;->access$300(Lcom/techno/technoui/themes/jellybean/statusbar/JbTicker;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_2

    .line 243
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/statusbar/JbTicker$1;->this$0:Lcom/techno/technoui/themes/jellybean/statusbar/JbTicker;

    invoke-static {v0}, Lcom/techno/technoui/themes/jellybean/statusbar/JbTicker;->access$300(Lcom/techno/technoui/themes/jellybean/statusbar/JbTicker;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/techno/technoui/themes/jellybean/statusbar/JbTicker$Segment;

    .line 245
    iget-boolean v1, v0, Lcom/techno/technoui/themes/jellybean/statusbar/JbTicker$Segment;->first:Z

    if-eqz v1, :cond_0

    .line 249
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/statusbar/JbTicker$1;->this$0:Lcom/techno/technoui/themes/jellybean/statusbar/JbTicker;

    invoke-static {v1}, Lcom/techno/technoui/themes/jellybean/statusbar/JbTicker;->access$400(Lcom/techno/technoui/themes/jellybean/statusbar/JbTicker;)Landroid/widget/ImageSwitcher;

    move-result-object v1

    iget-object v2, v0, Lcom/techno/technoui/themes/jellybean/statusbar/JbTicker$Segment;->icon:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v1, v2}, Landroid/widget/ImageSwitcher;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 251
    :cond_0
    invoke-virtual {v0}, Lcom/techno/technoui/themes/jellybean/statusbar/JbTicker$Segment;->advance()Ljava/lang/CharSequence;

    move-result-object v0

    .line 252
    if-nez v0, :cond_1

    .line 253
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/statusbar/JbTicker$1;->this$0:Lcom/techno/technoui/themes/jellybean/statusbar/JbTicker;

    invoke-static {v0}, Lcom/techno/technoui/themes/jellybean/statusbar/JbTicker;->access$300(Lcom/techno/technoui/themes/jellybean/statusbar/JbTicker;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    goto :goto_0

    .line 256
    :cond_1
    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/statusbar/JbTicker$1;->this$0:Lcom/techno/technoui/themes/jellybean/statusbar/JbTicker;

    invoke-static {v1}, Lcom/techno/technoui/themes/jellybean/statusbar/JbTicker;->access$000(Lcom/techno/technoui/themes/jellybean/statusbar/JbTicker;)Landroid/widget/TextSwitcher;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/widget/TextSwitcher;->setText(Ljava/lang/CharSequence;)V

    .line 257
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/statusbar/JbTicker$1;->this$0:Lcom/techno/technoui/themes/jellybean/statusbar/JbTicker;

    invoke-static {v0}, Lcom/techno/technoui/themes/jellybean/statusbar/JbTicker;->access$500(Lcom/techno/technoui/themes/jellybean/statusbar/JbTicker;)V

    .line 260
    :cond_2
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/statusbar/JbTicker$1;->this$0:Lcom/techno/technoui/themes/jellybean/statusbar/JbTicker;

    invoke-static {v0}, Lcom/techno/technoui/themes/jellybean/statusbar/JbTicker;->access$300(Lcom/techno/technoui/themes/jellybean/statusbar/JbTicker;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-nez v0, :cond_3

    .line 261
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/statusbar/JbTicker$1;->this$0:Lcom/techno/technoui/themes/jellybean/statusbar/JbTicker;

    invoke-static {v0}, Lcom/techno/technoui/themes/jellybean/statusbar/JbTicker;->access$600(Lcom/techno/technoui/themes/jellybean/statusbar/JbTicker;)Lcom/techno/technoui/themes/jellybean/statusbar/JbTicker$Listener;

    move-result-object v0

    invoke-interface {v0}, Lcom/techno/technoui/themes/jellybean/statusbar/JbTicker$Listener;->tickerDone()V

    .line 263
    :cond_3
    return-void
.end method
