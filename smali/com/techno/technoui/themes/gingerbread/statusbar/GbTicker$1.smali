.class public Lcom/techno/technoui/themes/gingerbread/statusbar/GbTicker$1;
.super Ljava/lang/Object;
.source "JbTicker.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/techno/technoui/themes/gingerbread/statusbar/GbTicker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/techno/technoui/themes/gingerbread/statusbar/GbTicker;


# direct methods
.method constructor <init>(Lcom/techno/technoui/themes/gingerbread/statusbar/GbTicker;)V
    .locals 0

    .prologue
    .line 240
    iput-object p1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/GbTicker$1;->this$0:Lcom/techno/technoui/themes/gingerbread/statusbar/GbTicker;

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
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/GbTicker$1;->this$0:Lcom/techno/technoui/themes/gingerbread/statusbar/GbTicker;

    invoke-static {v0}, Lcom/techno/technoui/themes/gingerbread/statusbar/GbTicker;->access$300(Lcom/techno/technoui/themes/gingerbread/statusbar/GbTicker;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_2

    .line 243
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/GbTicker$1;->this$0:Lcom/techno/technoui/themes/gingerbread/statusbar/GbTicker;

    invoke-static {v0}, Lcom/techno/technoui/themes/gingerbread/statusbar/GbTicker;->access$300(Lcom/techno/technoui/themes/gingerbread/statusbar/GbTicker;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/techno/technoui/themes/gingerbread/statusbar/GbTicker$Segment;

    .line 245
    iget-boolean v1, v0, Lcom/techno/technoui/themes/gingerbread/statusbar/GbTicker$Segment;->first:Z

    if-eqz v1, :cond_0

    .line 249
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/GbTicker$1;->this$0:Lcom/techno/technoui/themes/gingerbread/statusbar/GbTicker;

    invoke-static {v1}, Lcom/techno/technoui/themes/gingerbread/statusbar/GbTicker;->access$400(Lcom/techno/technoui/themes/gingerbread/statusbar/GbTicker;)Landroid/widget/ImageSwitcher;

    move-result-object v1

    iget-object v2, v0, Lcom/techno/technoui/themes/gingerbread/statusbar/GbTicker$Segment;->icon:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v1, v2}, Landroid/widget/ImageSwitcher;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 251
    :cond_0
    invoke-virtual {v0}, Lcom/techno/technoui/themes/gingerbread/statusbar/GbTicker$Segment;->advance()Ljava/lang/CharSequence;

    move-result-object v0

    .line 252
    if-nez v0, :cond_1

    .line 253
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/GbTicker$1;->this$0:Lcom/techno/technoui/themes/gingerbread/statusbar/GbTicker;

    invoke-static {v0}, Lcom/techno/technoui/themes/gingerbread/statusbar/GbTicker;->access$300(Lcom/techno/technoui/themes/gingerbread/statusbar/GbTicker;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    goto :goto_0

    .line 256
    :cond_1
    iget-object v1, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/GbTicker$1;->this$0:Lcom/techno/technoui/themes/gingerbread/statusbar/GbTicker;

    invoke-static {v1}, Lcom/techno/technoui/themes/gingerbread/statusbar/GbTicker;->access$000(Lcom/techno/technoui/themes/gingerbread/statusbar/GbTicker;)Landroid/widget/TextSwitcher;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/widget/TextSwitcher;->setText(Ljava/lang/CharSequence;)V

    .line 257
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/GbTicker$1;->this$0:Lcom/techno/technoui/themes/gingerbread/statusbar/GbTicker;

    invoke-static {v0}, Lcom/techno/technoui/themes/gingerbread/statusbar/GbTicker;->access$500(Lcom/techno/technoui/themes/gingerbread/statusbar/GbTicker;)V

    .line 260
    :cond_2
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/GbTicker$1;->this$0:Lcom/techno/technoui/themes/gingerbread/statusbar/GbTicker;

    invoke-static {v0}, Lcom/techno/technoui/themes/gingerbread/statusbar/GbTicker;->access$300(Lcom/techno/technoui/themes/gingerbread/statusbar/GbTicker;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-nez v0, :cond_3

    .line 261
    iget-object v0, p0, Lcom/techno/technoui/themes/gingerbread/statusbar/GbTicker$1;->this$0:Lcom/techno/technoui/themes/gingerbread/statusbar/GbTicker;

    invoke-static {v0}, Lcom/techno/technoui/themes/gingerbread/statusbar/GbTicker;->access$600(Lcom/techno/technoui/themes/gingerbread/statusbar/GbTicker;)Lcom/techno/technoui/themes/gingerbread/statusbar/GbTicker$Listener;

    move-result-object v0

    invoke-interface {v0}, Lcom/techno/technoui/themes/gingerbread/statusbar/GbTicker$Listener;->tickerDone()V

    .line 263
    :cond_3
    return-void
.end method
