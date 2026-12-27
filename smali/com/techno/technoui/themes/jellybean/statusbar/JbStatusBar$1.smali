.class public Lcom/techno/technoui/themes/jellybean/statusbar/JbStatusBar$1;
.super Ljava/lang/Object;
.source "JbStatusBar.java"

# interfaces
.implements Lcom/techno/technoui/themes/jellybean/statusbar/JbTicker$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/techno/technoui/themes/jellybean/statusbar/JbStatusBar;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/techno/technoui/themes/jellybean/statusbar/JbStatusBar;


# direct methods
.method constructor <init>(Lcom/techno/technoui/themes/jellybean/statusbar/JbStatusBar;)V
    .locals 0

    .prologue
    .line 52
    iput-object p1, p0, Lcom/techno/technoui/themes/jellybean/statusbar/JbStatusBar$1;->this$0:Lcom/techno/technoui/themes/jellybean/statusbar/JbStatusBar;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public tickerDone()V
    .locals 2

    .prologue
    .line 63
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/statusbar/JbStatusBar$1;->this$0:Lcom/techno/technoui/themes/jellybean/statusbar/JbStatusBar;

    invoke-static {v0}, Lcom/techno/technoui/themes/jellybean/statusbar/JbStatusBar;->access$000(Lcom/techno/technoui/themes/jellybean/statusbar/JbStatusBar;)Landroid/widget/LinearLayout;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 64
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/statusbar/JbStatusBar$1;->this$0:Lcom/techno/technoui/themes/jellybean/statusbar/JbStatusBar;

    invoke-static {v0}, Lcom/techno/technoui/themes/jellybean/statusbar/JbStatusBar;->access$100(Lcom/techno/technoui/themes/jellybean/statusbar/JbStatusBar;)Landroid/widget/LinearLayout;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 65
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/statusbar/JbStatusBar$1;->this$0:Lcom/techno/technoui/themes/jellybean/statusbar/JbStatusBar;

    invoke-static {v0}, Lcom/techno/technoui/themes/jellybean/statusbar/JbStatusBar;->access$000(Lcom/techno/technoui/themes/jellybean/statusbar/JbStatusBar;)Landroid/widget/LinearLayout;

    move-result-object v0

    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/statusbar/JbStatusBar$1;->this$0:Lcom/techno/technoui/themes/jellybean/statusbar/JbStatusBar;

    invoke-static {v1}, Lcom/techno/technoui/themes/jellybean/statusbar/JbStatusBar;->access$200(Lcom/techno/technoui/themes/jellybean/statusbar/JbStatusBar;)Landroid/accessibilityservice/AccessibilityService;

    move-result-object v1

    invoke-static {v1}, Lcom/techno/technoui/themes/jellybean/statusbar/JbTicker;->pushDownIn(Landroid/content/Context;)Landroid/view/animation/Animation;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->startAnimation(Landroid/view/animation/Animation;)V

    .line 66
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/statusbar/JbStatusBar$1;->this$0:Lcom/techno/technoui/themes/jellybean/statusbar/JbStatusBar;

    invoke-static {v0}, Lcom/techno/technoui/themes/jellybean/statusbar/JbStatusBar;->access$100(Lcom/techno/technoui/themes/jellybean/statusbar/JbStatusBar;)Landroid/widget/LinearLayout;

    move-result-object v0

    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/statusbar/JbStatusBar$1;->this$0:Lcom/techno/technoui/themes/jellybean/statusbar/JbStatusBar;

    invoke-static {v1}, Lcom/techno/technoui/themes/jellybean/statusbar/JbStatusBar;->access$200(Lcom/techno/technoui/themes/jellybean/statusbar/JbStatusBar;)Landroid/accessibilityservice/AccessibilityService;

    move-result-object v1

    invoke-static {v1}, Lcom/techno/technoui/themes/jellybean/statusbar/JbTicker;->pushDownOut(Landroid/content/Context;)Landroid/view/animation/Animation;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->startAnimation(Landroid/view/animation/Animation;)V

    .line 67
    return-void
.end method

.method public tickerHalting()V
    .locals 2

    .prologue
    .line 71
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/statusbar/JbStatusBar$1;->this$0:Lcom/techno/technoui/themes/jellybean/statusbar/JbStatusBar;

    invoke-static {v0}, Lcom/techno/technoui/themes/jellybean/statusbar/JbStatusBar;->access$000(Lcom/techno/technoui/themes/jellybean/statusbar/JbStatusBar;)Landroid/widget/LinearLayout;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 72
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/statusbar/JbStatusBar$1;->this$0:Lcom/techno/technoui/themes/jellybean/statusbar/JbStatusBar;

    invoke-static {v0}, Lcom/techno/technoui/themes/jellybean/statusbar/JbStatusBar;->access$100(Lcom/techno/technoui/themes/jellybean/statusbar/JbStatusBar;)Landroid/widget/LinearLayout;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 73
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/statusbar/JbStatusBar$1;->this$0:Lcom/techno/technoui/themes/jellybean/statusbar/JbStatusBar;

    invoke-static {v0}, Lcom/techno/technoui/themes/jellybean/statusbar/JbStatusBar;->access$000(Lcom/techno/technoui/themes/jellybean/statusbar/JbStatusBar;)Landroid/widget/LinearLayout;

    move-result-object v0

    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/statusbar/JbStatusBar$1;->this$0:Lcom/techno/technoui/themes/jellybean/statusbar/JbStatusBar;

    invoke-static {v1}, Lcom/techno/technoui/themes/jellybean/statusbar/JbStatusBar;->access$200(Lcom/techno/technoui/themes/jellybean/statusbar/JbStatusBar;)Landroid/accessibilityservice/AccessibilityService;

    move-result-object v1

    invoke-static {v1}, Lcom/techno/technoui/themes/jellybean/statusbar/JbTicker;->fadeIn(Landroid/content/Context;)Landroid/view/animation/Animation;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->startAnimation(Landroid/view/animation/Animation;)V

    .line 74
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/statusbar/JbStatusBar$1;->this$0:Lcom/techno/technoui/themes/jellybean/statusbar/JbStatusBar;

    invoke-static {v0}, Lcom/techno/technoui/themes/jellybean/statusbar/JbStatusBar;->access$100(Lcom/techno/technoui/themes/jellybean/statusbar/JbStatusBar;)Landroid/widget/LinearLayout;

    move-result-object v0

    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/statusbar/JbStatusBar$1;->this$0:Lcom/techno/technoui/themes/jellybean/statusbar/JbStatusBar;

    invoke-static {v1}, Lcom/techno/technoui/themes/jellybean/statusbar/JbStatusBar;->access$200(Lcom/techno/technoui/themes/jellybean/statusbar/JbStatusBar;)Landroid/accessibilityservice/AccessibilityService;

    move-result-object v1

    invoke-static {v1}, Lcom/techno/technoui/themes/jellybean/statusbar/JbTicker;->fadeOut(Landroid/content/Context;)Landroid/view/animation/Animation;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->startAnimation(Landroid/view/animation/Animation;)V

    .line 75
    return-void
.end method

.method public tickerStarting()V
    .locals 2

    .prologue
    .line 55
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/statusbar/JbStatusBar$1;->this$0:Lcom/techno/technoui/themes/jellybean/statusbar/JbStatusBar;

    invoke-static {v0}, Lcom/techno/technoui/themes/jellybean/statusbar/JbStatusBar;->access$000(Lcom/techno/technoui/themes/jellybean/statusbar/JbStatusBar;)Landroid/widget/LinearLayout;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 56
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/statusbar/JbStatusBar$1;->this$0:Lcom/techno/technoui/themes/jellybean/statusbar/JbStatusBar;

    invoke-static {v0}, Lcom/techno/technoui/themes/jellybean/statusbar/JbStatusBar;->access$100(Lcom/techno/technoui/themes/jellybean/statusbar/JbStatusBar;)Landroid/widget/LinearLayout;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 57
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/statusbar/JbStatusBar$1;->this$0:Lcom/techno/technoui/themes/jellybean/statusbar/JbStatusBar;

    invoke-static {v0}, Lcom/techno/technoui/themes/jellybean/statusbar/JbStatusBar;->access$100(Lcom/techno/technoui/themes/jellybean/statusbar/JbStatusBar;)Landroid/widget/LinearLayout;

    move-result-object v0

    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/statusbar/JbStatusBar$1;->this$0:Lcom/techno/technoui/themes/jellybean/statusbar/JbStatusBar;

    invoke-static {v1}, Lcom/techno/technoui/themes/jellybean/statusbar/JbStatusBar;->access$200(Lcom/techno/technoui/themes/jellybean/statusbar/JbStatusBar;)Landroid/accessibilityservice/AccessibilityService;

    move-result-object v1

    invoke-static {v1}, Lcom/techno/technoui/themes/jellybean/statusbar/JbTicker;->pushUpIn(Landroid/content/Context;)Landroid/view/animation/Animation;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->startAnimation(Landroid/view/animation/Animation;)V

    .line 58
    iget-object v0, p0, Lcom/techno/technoui/themes/jellybean/statusbar/JbStatusBar$1;->this$0:Lcom/techno/technoui/themes/jellybean/statusbar/JbStatusBar;

    invoke-static {v0}, Lcom/techno/technoui/themes/jellybean/statusbar/JbStatusBar;->access$000(Lcom/techno/technoui/themes/jellybean/statusbar/JbStatusBar;)Landroid/widget/LinearLayout;

    move-result-object v0

    iget-object v1, p0, Lcom/techno/technoui/themes/jellybean/statusbar/JbStatusBar$1;->this$0:Lcom/techno/technoui/themes/jellybean/statusbar/JbStatusBar;

    invoke-static {v1}, Lcom/techno/technoui/themes/jellybean/statusbar/JbStatusBar;->access$200(Lcom/techno/technoui/themes/jellybean/statusbar/JbStatusBar;)Landroid/accessibilityservice/AccessibilityService;

    move-result-object v1

    invoke-static {v1}, Lcom/techno/technoui/themes/jellybean/statusbar/JbTicker;->pushUpOut(Landroid/content/Context;)Landroid/view/animation/Animation;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->startAnimation(Landroid/view/animation/Animation;)V

    .line 59
    return-void
.end method
