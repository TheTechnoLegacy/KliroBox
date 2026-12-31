.class public Lcom/techno/technoui/themes/honeycomb/statusbar/H32PhoneBar$SlotIcon;
.super Ljava/lang/Object;
.source "H32PhoneBar.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/techno/technoui/themes/honeycomb/statusbar/H32PhoneBar;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = "SlotIcon"
.end annotation

.field final slot:Ljava/lang/String;

.field final synthetic this$0:Lcom/techno/technoui/themes/honeycomb/statusbar/H32PhoneBar;

.field final view:Lcom/techno/technoui/themes/honeycomb/statusbar/H32PhoneBar$IconView;

.method constructor <init>(Lcom/techno/technoui/themes/honeycomb/statusbar/H32PhoneBar;Ljava/lang/String;)V
  .registers 5
  .prologue
  .line 290
    iput-object p1, p0, Lcom/techno/technoui/themes/honeycomb/statusbar/H32PhoneBar$SlotIcon;->this$0:Lcom/techno/technoui/themes/honeycomb/statusbar/H32PhoneBar;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 291
    iput-object p2, p0, Lcom/techno/technoui/themes/honeycomb/statusbar/H32PhoneBar$SlotIcon;->slot:Ljava/lang/String;
  .line 292
    new-instance v0, Lcom/techno/technoui/themes/honeycomb/statusbar/H32PhoneBar$IconView;
    iget-object v1, p1, Lcom/techno/technoui/themes/honeycomb/statusbar/H32PhoneBar;->svc:Landroid/accessibilityservice/AccessibilityService;
    invoke-direct { v0, p1, v1 }, Lcom/techno/technoui/themes/honeycomb/statusbar/H32PhoneBar$IconView;-><init>(Lcom/techno/technoui/themes/honeycomb/statusbar/H32PhoneBar;Landroid/content/Context;)V
    iput-object v0, p0, Lcom/techno/technoui/themes/honeycomb/statusbar/H32PhoneBar$SlotIcon;->view:Lcom/techno/technoui/themes/honeycomb/statusbar/H32PhoneBar$IconView;
  .line 293
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/statusbar/H32PhoneBar$SlotIcon;->view:Lcom/techno/technoui/themes/honeycomb/statusbar/H32PhoneBar$IconView;
    const/16 v1, 8
    invoke-virtual { v0, v1 }, Lcom/techno/technoui/themes/honeycomb/statusbar/H32PhoneBar$IconView;->setVisibility(I)V
  .line 294
    return-void
.end method

.method set(Ljava/lang/String;I)V
  .registers 5
  .prologue
  .line 297
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/statusbar/H32PhoneBar$SlotIcon;->this$0:Lcom/techno/technoui/themes/honeycomb/statusbar/H32PhoneBar;
    invoke-virtual { v0, p1 }, Lcom/techno/technoui/themes/honeycomb/statusbar/H32PhoneBar;->res(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    move-result-object v0
  .line 298
    if-eqz v0, :L0
  .line 299
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/statusbar/H32PhoneBar$SlotIcon;->view:Lcom/techno/technoui/themes/honeycomb/statusbar/H32PhoneBar$IconView;
    invoke-virtual { v1, v0 }, Lcom/techno/technoui/themes/honeycomb/statusbar/H32PhoneBar$IconView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
  .line 300
    iget-object v0, p0, Lcom/techno/technoui/themes/honeycomb/statusbar/H32PhoneBar$SlotIcon;->view:Lcom/techno/technoui/themes/honeycomb/statusbar/H32PhoneBar$IconView;
    invoke-virtual { v0, p2 }, Lcom/techno/technoui/themes/honeycomb/statusbar/H32PhoneBar$IconView;->setImageLevel(I)V
  :L0
  .line 302
    return-void
.end method

.method visible(Z)V
  .registers 4
  .prologue
  .line 305
    iget-object v1, p0, Lcom/techno/technoui/themes/honeycomb/statusbar/H32PhoneBar$SlotIcon;->view:Lcom/techno/technoui/themes/honeycomb/statusbar/H32PhoneBar$IconView;
    if-eqz p1, :L1
    const/4 v0, 0
  :L0
    invoke-virtual { v1, v0 }, Lcom/techno/technoui/themes/honeycomb/statusbar/H32PhoneBar$IconView;->setVisibility(I)V
  .line 306
    return-void
  :L1
  .line 305
    const/16 v0, 8
    goto :L0
.end method
