.class public final Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$H;
.super Landroid/os/Handler;
.source "QSTile.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 20
  name = "H"
.end annotation

.field private final static CLICK:I = 2

.field private final static DESTROY:I = 10

.field private final static LONG_CLICK:I = 4

.field private final static REFRESH_STATE:I = 5

.field private final static SCAN_STATE_CHANGED:I = 9

.field private final static SECONDARY_CLICK:I = 3

.field private final static SET_CALLBACK:I = 1

.field private final static SHOW_DETAIL:I = 6

.field private final static TOGGLE_STATE_CHANGED:I = 8

.field private final static USER_SWITCH:I = 7

.field final synthetic this$0:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;

.method private constructor <init>(Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;Landroid/os/Looper;)V
  .registers 3
  .prologue
  .line 226
    iput-object p1, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$H;->this$0:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;
  .line 227
    invoke-direct { p0, p2 }, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V
  .line 228
    return-void
.end method

.method synthetic constructor <init>(Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;Landroid/os/Looper;Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$1;)V
  .registers 4
  .prologue
  .line 214
    invoke-direct { p0, p1, p2 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$H;-><init>(Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;Landroid/os/Looper;)V
    return-void
.end method

.method public handleMessage(Landroid/os/Message;)V
  .catch Ljava/lang/Throwable; { :L0 .. :L3 } :L4
  .catch Ljava/lang/Throwable; { :L5 .. :L20 } :L4
  .registers 7
  .prologue
    const/4 v2, 0
    const/4 v0, 1
  .line 232
    const/4 v1, 0
  :L0
  .line 234
    iget v3, p1, Landroid/os/Message;->what:I
    if-ne v3, v0, :L2
  .line 235
    const-string v1, "handleSetCallback"
  .line 236
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$H;->this$0:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;
    check-cast v0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$Callback;
    invoke-static { v2, v0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;->access$100(Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$Callback;)V
  :L1
  .line 273
    return-void
  :L2
  .line 237
    iget v3, p1, Landroid/os/Message;->what:I
    const/4 v4, 2
    if-ne v3, v4, :L5
  .line 238
    const-string v1, "handleClick"
  .line 239
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$H;->this$0:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;
    const/4 v2, 1
    invoke-static { v0, v2 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;->access$202(Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;Z)Z
  .line 240
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$H;->this$0:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;->handleClick()V
  :L3
    goto :L1
  :L4
  .line 268
    move-exception v0
  .line 269
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v3, "Error in "
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
  .line 270
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$H;->this$0:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;
    iget-object v2, v2, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;->TAG:Ljava/lang/String;
    invoke-static { v2, v1, v0 }, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
  .line 271
    iget-object v2, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$H;->this$0:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;
    iget-object v2, v2, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;->mHost:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$Host;
    invoke-interface { v2, v1, v0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$Host;->warn(Ljava/lang/String;Ljava/lang/Throwable;)V
    goto :L1
  :L5
  .line 241
    iget v3, p1, Landroid/os/Message;->what:I
    const/4 v4, 3
    if-ne v3, v4, :L6
  .line 242
    const-string v1, "handleSecondaryClick"
  .line 243
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$H;->this$0:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;->handleSecondaryClick()V
    goto :L1
  :L6
  .line 244
    iget v3, p1, Landroid/os/Message;->what:I
    const/4 v4, 4
    if-ne v3, v4, :L7
  .line 245
    const-string v1, "handleLongClick"
  .line 246
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$H;->this$0:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;->handleLongClick()V
    goto :L1
  :L7
  .line 247
    iget v3, p1, Landroid/os/Message;->what:I
    const/4 v4, 5
    if-ne v3, v4, :L8
  .line 248
    const-string v1, "handleRefreshState"
  .line 249
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$H;->this$0:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;
    iget-object v2, p1, Landroid/os/Message;->obj:Ljava/lang/Object;
    invoke-virtual { v0, v2 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;->handleRefreshState(Ljava/lang/Object;)V
    goto :L1
  :L8
  .line 250
    iget v3, p1, Landroid/os/Message;->what:I
    const/4 v4, 6
    if-ne v3, v4, :L11
  .line 251
    const-string v1, "handleShowDetail"
  .line 252
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$H;->this$0:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;
    iget v4, p1, Landroid/os/Message;->arg1:I
    if-eqz v4, :L10
  :L9
    invoke-static { v3, v0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;->access$300(Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;Z)V
    goto :L1
  :L10
    move v0, v2
    goto :L9
  :L11
  .line 253
    iget v3, p1, Landroid/os/Message;->what:I
    const/4 v4, 7
    if-ne v3, v4, :L12
  .line 254
    const-string v1, "handleUserSwitch"
  .line 255
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$H;->this$0:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;
    iget v2, p1, Landroid/os/Message;->arg1:I
    invoke-virtual { v0, v2 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;->handleUserSwitch(I)V
    goto/16 :L1
  :L12
  .line 256
    iget v3, p1, Landroid/os/Message;->what:I
    const/16 v4, 8
    if-ne v3, v4, :L15
  .line 257
    const-string v1, "handleToggleStateChanged"
  .line 258
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$H;->this$0:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;
    iget v4, p1, Landroid/os/Message;->arg1:I
    if-eqz v4, :L14
  :L13
    invoke-static { v3, v0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;->access$400(Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;Z)V
    goto/16 :L1
  :L14
    move v0, v2
    goto :L13
  :L15
  .line 259
    iget v3, p1, Landroid/os/Message;->what:I
    const/16 v4, 9
    if-ne v3, v4, :L18
  .line 260
    const-string v1, "handleScanStateChanged"
  .line 261
    iget-object v3, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$H;->this$0:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;
    iget v4, p1, Landroid/os/Message;->arg1:I
    if-eqz v4, :L17
  :L16
    invoke-static { v3, v0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;->access$500(Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;Z)V
    goto/16 :L1
  :L17
    move v0, v2
    goto :L16
  :L18
  .line 262
    iget v0, p1, Landroid/os/Message;->what:I
    const/16 v2, 10
    if-ne v0, v2, :L19
  .line 263
    const-string v1, "handleDestroy"
  .line 264
    iget-object v0, p0, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile$H;->this$0:Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;
    invoke-virtual { v0 }, Lcom/techno/technoui/themes/lollipop/panel/qs/QSTile;->handleDestroy()V
    goto/16 :L1
  :L19
  .line 266
    new-instance v0, Ljava/lang/IllegalArgumentException;
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v3, "Unknown msg: "
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    iget v3, p1, Landroid/os/Message;->what:I
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-direct { v0, v2 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v0
  :L20
.end method
