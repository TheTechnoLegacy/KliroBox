.class Lcom/techno/technoui/qs/QsSettingsActivity$2;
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

.field final synthetic val$pos:I


# direct methods
.method constructor <init>(Lcom/techno/technoui/qs/QsSettingsActivity;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 171
    iput-object p1, p0, Lcom/techno/technoui/qs/QsSettingsActivity$2;->this$0:Lcom/techno/technoui/qs/QsSettingsActivity;

    iput p2, p0, Lcom/techno/technoui/qs/QsSettingsActivity$2;->val$pos:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .prologue
    .line 173
    iget-object v0, p0, Lcom/techno/technoui/qs/QsSettingsActivity$2;->this$0:Lcom/techno/technoui/qs/QsSettingsActivity;

    iget v1, p0, Lcom/techno/technoui/qs/QsSettingsActivity$2;->val$pos:I

    invoke-virtual {v0, v1}, Lcom/techno/technoui/qs/QsSettingsActivity;->menu(I)V

    .line 174
    return-void
.end method
