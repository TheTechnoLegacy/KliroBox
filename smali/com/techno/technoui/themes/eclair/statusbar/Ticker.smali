.class abstract Lcom/techno/technoui/themes/eclair/statusbar/Ticker;
.super Ljava/lang/Object;
.source "Ticker.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/techno/technoui/themes/eclair/statusbar/Ticker$Segment;
  }
.end annotation

.field private final static TICKER_SEGMENT_DELAY:I = 3000

.field private final advanceTicker:Ljava/lang/Runnable;

.field private final handler:Landroid/os/Handler;

.field private final iconSwitcher:Landroid/widget/ImageSwitcher;

.field private final paint:Landroid/text/TextPaint;

.field private final segments:Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/ArrayList",
      "<",
      "Lcom/techno/technoui/themes/eclair/statusbar/Ticker$Segment;",
      ">;"
    }
  .end annotation
.end field

.field private final textSwitcher:Landroid/widget/TextSwitcher;

.method constructor <init>(Landroid/widget/ImageSwitcher;Landroid/widget/TextSwitcher;)V
  .registers 4
  .prologue
  .line 111
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 105
    new-instance v0, Landroid/os/Handler;
    invoke-direct { v0 }, Landroid/os/Handler;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/Ticker;->handler:Landroid/os/Handler;
  .line 106
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/Ticker;->segments:Ljava/util/ArrayList;
  .line 175
    new-instance v0, Lcom/techno/technoui/themes/eclair/statusbar/Ticker$1;
    invoke-direct { v0, p0 }, Lcom/techno/technoui/themes/eclair/statusbar/Ticker$1;-><init>(Lcom/techno/technoui/themes/eclair/statusbar/Ticker;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/Ticker;->advanceTicker:Ljava/lang/Runnable;
  .line 112
    iput-object p1, p0, Lcom/techno/technoui/themes/eclair/statusbar/Ticker;->iconSwitcher:Landroid/widget/ImageSwitcher;
  .line 113
    iput-object p2, p0, Lcom/techno/technoui/themes/eclair/statusbar/Ticker;->textSwitcher:Landroid/widget/TextSwitcher;
  .line 114
    const/4 v0, 0
    invoke-virtual { p2, v0 }, Landroid/widget/TextSwitcher;->getChildAt(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
    invoke-virtual { v0 }, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;
    move-result-object v0
    iput-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/Ticker;->paint:Landroid/text/TextPaint;
  .line 115
    return-void
.end method

.method static synthetic access$000(Lcom/techno/technoui/themes/eclair/statusbar/Ticker;)Landroid/widget/TextSwitcher;
  .registers 2
  .prologue
  .line 15
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/Ticker;->textSwitcher:Landroid/widget/TextSwitcher;
    return-object v0
.end method

.method static synthetic access$100(Lcom/techno/technoui/themes/eclair/statusbar/Ticker;)Landroid/text/TextPaint;
  .registers 2
  .prologue
  .line 15
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/Ticker;->paint:Landroid/text/TextPaint;
    return-object v0
.end method

.method static synthetic access$200(Lcom/techno/technoui/themes/eclair/statusbar/Ticker;)Ljava/util/ArrayList;
  .registers 2
  .prologue
  .line 15
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/Ticker;->segments:Ljava/util/ArrayList;
    return-object v0
.end method

.method static synthetic access$300(Lcom/techno/technoui/themes/eclair/statusbar/Ticker;)Landroid/widget/ImageSwitcher;
  .registers 2
  .prologue
  .line 15
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/Ticker;->iconSwitcher:Landroid/widget/ImageSwitcher;
    return-object v0
.end method

.method static synthetic access$400(Lcom/techno/technoui/themes/eclair/statusbar/Ticker;)V
  .registers 1
  .prologue
  .line 15
    invoke-direct { p0 }, Lcom/techno/technoui/themes/eclair/statusbar/Ticker;->scheduleAdvance()V
    return-void
.end method

.method private scheduleAdvance()V
  .registers 5
  .prologue
  .line 204
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/Ticker;->handler:Landroid/os/Handler;
    iget-object v1, p0, Lcom/techno/technoui/themes/eclair/statusbar/Ticker;->advanceTicker:Ljava/lang/Runnable;
    const-wide/16 v2, 3000
    invoke-virtual { v0, v1, v2, v3 }, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
  .line 205
    return-void
.end method

.method addEntry(Ljava/lang/String;Landroid/graphics/drawable/Drawable;Ljava/lang/CharSequence;)V
  .registers 9
  .prologue
    const/4 v4, 0
  .line 118
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/Ticker;->segments:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v2
  .line 120
    new-instance v3, Lcom/techno/technoui/themes/eclair/statusbar/Ticker$Segment;
    invoke-direct { v3, p0, p1, p2, p3 }, Lcom/techno/technoui/themes/eclair/statusbar/Ticker$Segment;-><init>(Lcom/techno/technoui/themes/eclair/statusbar/Ticker;Ljava/lang/String;Landroid/graphics/drawable/Drawable;Ljava/lang/CharSequence;)V
  .line 124
    const/4 v0, 1
    move v1, v0
  :L0
    if-ge v1, v2, :L3
  .line 125
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/Ticker;->segments:Ljava/util/ArrayList;
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/eclair/statusbar/Ticker$Segment;
    iget-object v0, v0, Lcom/techno/technoui/themes/eclair/statusbar/Ticker$Segment;->key:Ljava/lang/String;
    invoke-virtual { p1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L2
  .line 126
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/Ticker;->segments:Ljava/util/ArrayList;
    invoke-virtual { v0, v1, v3 }, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;
  :L1
  .line 148
    return-void
  :L2
  .line 124
    add-int/lit8 v0, v1, 1
    move v1, v0
    goto :L0
  :L3
  .line 131
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/Ticker;->segments:Ljava/util/ArrayList;
    invoke-virtual { v0, v3 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  .line 133
    if-nez v2, :L1
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/Ticker;->segments:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    if-lez v0, :L1
  .line 134
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/Ticker;->segments:Ljava/util/ArrayList;
    invoke-virtual { v0, v4 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/eclair/statusbar/Ticker$Segment;
  .line 135
    iput-boolean v4, v0, Lcom/techno/technoui/themes/eclair/statusbar/Ticker$Segment;->first:Z
  .line 137
    iget-object v1, p0, Lcom/techno/technoui/themes/eclair/statusbar/Ticker;->iconSwitcher:Landroid/widget/ImageSwitcher;
    invoke-virtual { v1, v4 }, Landroid/widget/ImageSwitcher;->setAnimateFirstView(Z)V
  .line 138
    iget-object v1, p0, Lcom/techno/technoui/themes/eclair/statusbar/Ticker;->iconSwitcher:Landroid/widget/ImageSwitcher;
    invoke-virtual { v1 }, Landroid/widget/ImageSwitcher;->reset()V
  .line 139
    iget-object v1, p0, Lcom/techno/technoui/themes/eclair/statusbar/Ticker;->iconSwitcher:Landroid/widget/ImageSwitcher;
    iget-object v2, v0, Lcom/techno/technoui/themes/eclair/statusbar/Ticker$Segment;->icon:Landroid/graphics/drawable/Drawable;
    invoke-virtual { v1, v2 }, Landroid/widget/ImageSwitcher;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
  .line 141
    iget-object v1, p0, Lcom/techno/technoui/themes/eclair/statusbar/Ticker;->textSwitcher:Landroid/widget/TextSwitcher;
    invoke-virtual { v1, v4 }, Landroid/widget/TextSwitcher;->setAnimateFirstView(Z)V
  .line 142
    iget-object v1, p0, Lcom/techno/technoui/themes/eclair/statusbar/Ticker;->textSwitcher:Landroid/widget/TextSwitcher;
    invoke-virtual { v1 }, Landroid/widget/TextSwitcher;->reset()V
  .line 143
    iget-object v1, p0, Lcom/techno/technoui/themes/eclair/statusbar/Ticker;->textSwitcher:Landroid/widget/TextSwitcher;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/eclair/statusbar/Ticker$Segment;->getText()Ljava/lang/CharSequence;
    move-result-object v0
    invoke-virtual { v1, v0 }, Landroid/widget/TextSwitcher;->setText(Ljava/lang/CharSequence;)V
  .line 145
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/eclair/statusbar/Ticker;->tickerStarting()V
  .line 146
    invoke-direct { p0 }, Lcom/techno/technoui/themes/eclair/statusbar/Ticker;->scheduleAdvance()V
    goto :L1
.end method

.method cancel()V
  .registers 3
  .prologue
  .line 159
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/Ticker;->handler:Landroid/os/Handler;
    iget-object v1, p0, Lcom/techno/technoui/themes/eclair/statusbar/Ticker;->advanceTicker:Ljava/lang/Runnable;
    invoke-virtual { v0, v1 }, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V
  .line 160
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/Ticker;->segments:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->clear()V
  .line 161
    return-void
.end method

.method halt()V
  .registers 1
  .prologue
  .line 164
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/eclair/statusbar/Ticker;->cancel()V
  .line 165
    invoke-virtual { p0 }, Lcom/techno/technoui/themes/eclair/statusbar/Ticker;->tickerHalting()V
  .line 166
    return-void
.end method

.method reflowText()V
  .registers 3
  .prologue
  .line 169
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/Ticker;->segments:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    if-lez v0, :L0
  .line 170
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/Ticker;->segments:Ljava/util/ArrayList;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/eclair/statusbar/Ticker$Segment;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/eclair/statusbar/Ticker$Segment;->getText()Ljava/lang/CharSequence;
    move-result-object v0
  .line 171
    iget-object v1, p0, Lcom/techno/technoui/themes/eclair/statusbar/Ticker;->textSwitcher:Landroid/widget/TextSwitcher;
    invoke-virtual { v1, v0 }, Landroid/widget/TextSwitcher;->setCurrentText(Ljava/lang/CharSequence;)V
  :L0
  .line 173
    return-void
.end method

.method removeEntry(Ljava/lang/String;)V
  .registers 4
  .prologue
  .line 151
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/Ticker;->segments:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    add-int/lit8 v0, v0, -1
    move v1, v0
  :L0
    const/4 v0, 1
    if-lt v1, v0, :L2
  .line 152
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/Ticker;->segments:Ljava/util/ArrayList;
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/themes/eclair/statusbar/Ticker$Segment;
    iget-object v0, v0, Lcom/techno/technoui/themes/eclair/statusbar/Ticker$Segment;->key:Ljava/lang/String;
    invoke-virtual { p1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L1
  .line 153
    iget-object v0, p0, Lcom/techno/technoui/themes/eclair/statusbar/Ticker;->segments:Ljava/util/ArrayList;
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;
  :L1
  .line 151
    add-int/lit8 v0, v1, -1
    move v1, v0
    goto :L0
  :L2
  .line 156
    return-void
.end method

.method abstract tickerDone()V
.end method

.method abstract tickerHalting()V
.end method

.method abstract tickerStarting()V
.end method
