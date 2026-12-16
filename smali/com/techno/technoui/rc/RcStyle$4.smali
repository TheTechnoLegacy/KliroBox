.class Lcom/techno/technoui/rc/RcStyle$4;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "RcStyle.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/techno/technoui/rc/RcStyle;->loadThumbs(Ljava/util/List;ILcom/techno/technoui/rc/RcStyle$Panel;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic val$g:I

.field final synthetic val$items:Ljava/util/List;

.field final synthetic val$panel:Lcom/techno/technoui/rc/RcStyle$Panel;

.method constructor <init>(Ljava/util/List;ILcom/techno/technoui/rc/RcStyle$Panel;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 4
  .prologue
  .line 261
    iput-object p1, p0, Lcom/techno/technoui/rc/RcStyle$4;->val$items:Ljava/util/List;
    iput p2, p0, Lcom/techno/technoui/rc/RcStyle$4;->val$g:I
    iput-object p3, p0, Lcom/techno/technoui/rc/RcStyle$4;->val$panel:Lcom/techno/technoui/rc/RcStyle$Panel;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .catch Ljava/lang/Throwable; { :L0 .. :L9 } :L2
  .registers 6
  :L0
  .prologue
  .line 265
    sget-object v0, Lcom/techno/technoui/rc/RcStyle;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-static { v0 }, Lcom/techno/technoui/rc/RcStore;->fromRoot(Landroid/content/Context;)Ljava/util/List;
    move-result-object v0
  .line 266
    new-instance v2, Ljava/util/HashMap;
    invoke-direct { v2 }, Ljava/util/HashMap;-><init>()V
  .line 267
    invoke-interface { v0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L1
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L4
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/rc/RcItem;
  .line 268
    iget-object v3, v0, Lcom/techno/technoui/rc/RcItem;->pkg:Ljava/lang/String;
    iget v0, v0, Lcom/techno/technoui/rc/RcItem;->taskId:I
    invoke-static { v0 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v0
    invoke-virtual { v2, v3, v0 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    goto :L1
  :L2
  .line 298
    move-exception v0
  :L3
  .line 301
    return-void
  :L4
  .line 270
    iget-object v0, p0, Lcom/techno/technoui/rc/RcStyle$4;->val$items:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v3
  :L5
    invoke-interface { v3 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L6
    invoke-interface { v3 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/rc/RcItem;
  .line 271
    iget-object v1, v0, Lcom/techno/technoui/rc/RcItem;->pkg:Ljava/lang/String;
    invoke-virtual { v2, v1 }, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/Integer;
  .line 272
    if-eqz v1, :L5
  .line 273
    invoke-virtual { v1 }, Ljava/lang/Integer;->intValue()I
    move-result v1
    iput v1, v0, Lcom/techno/technoui/rc/RcItem;->taskId:I
    goto :L5
  :L6
  .line 276
    invoke-static { }, Lcom/techno/technoui/rc/RcStore;->scanSnaps()V
  .line 277
    iget-object v0, p0, Lcom/techno/technoui/rc/RcStyle$4;->val$items:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v2
  :L7
    invoke-interface { v2 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L3
    invoke-interface { v2 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/techno/technoui/rc/RcItem;
  .line 278
    iget v1, p0, Lcom/techno/technoui/rc/RcStyle$4;->val$g:I
    sget v3, Lcom/techno/technoui/rc/RcStyle;->gen:I
    if-ne v1, v3, :L3
  .line 281
    sget-object v1, Lcom/techno/technoui/rc/RcStore;->thumbs:Ljava/util/HashMap;
    iget-object v3, v0, Lcom/techno/technoui/rc/RcItem;->pkg:Ljava/lang/String;
    invoke-virtual { v1, v3 }, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Landroid/graphics/Bitmap;
  .line 282
    if-nez v1, :L8
  .line 283
    invoke-static { v0 }, Lcom/techno/technoui/rc/RcStore;->loadThumb(Lcom/techno/technoui/rc/RcItem;)Landroid/graphics/Bitmap;
    move-result-object v1
  :L8
  .line 285
    if-eqz v1, :L7
  .line 286
    sget-object v3, Lcom/techno/technoui/rc/RcStore;->thumbs:Ljava/util/HashMap;
    iget-object v4, v0, Lcom/techno/technoui/rc/RcItem;->pkg:Ljava/lang/String;
    invoke-virtual { v3, v4, v1 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 288
    sget-object v3, Lcom/techno/technoui/rc/RcStyle;->H:Landroid/os/Handler;
    new-instance v4, Lcom/techno/technoui/rc/RcStyle$4$1;
    invoke-direct { v4, p0, v0, v1 }, Lcom/techno/technoui/rc/RcStyle$4$1;-><init>(Lcom/techno/technoui/rc/RcStyle$4;Lcom/techno/technoui/rc/RcItem;Landroid/graphics/Bitmap;)V
    invoke-virtual { v3, v4 }, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
  :L9
    goto :L7
.end method
