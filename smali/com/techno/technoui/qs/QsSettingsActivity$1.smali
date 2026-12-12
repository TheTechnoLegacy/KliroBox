.class Lcom/techno/technoui/qs/QsSettingsActivity$1;
.super Ljava/lang/Object;
.source "QsSettingsActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/techno/technoui/qs/QsSettingsActivity;->tile(Ljava/lang/Object;I)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/techno/technoui/qs/QsSettingsActivity;


# direct methods
.method constructor <init>(Lcom/techno/technoui/qs/QsSettingsActivity;)V
    .locals 0

    .prologue
    .line 120
    iput-object p1, p0, Lcom/techno/technoui/qs/QsSettingsActivity$1;->this$0:Lcom/techno/technoui/qs/QsSettingsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .prologue
    .line 122
    iget-object v0, p0, Lcom/techno/technoui/qs/QsSettingsActivity$1;->this$0:Lcom/techno/technoui/qs/QsSettingsActivity;

    invoke-virtual {v0}, Lcom/techno/technoui/qs/QsSettingsActivity;->add()V

    .line 123
    return-void
.end method
